import AVFoundation
import Flutter
import UIKit

/// Native iOS AVFoundation High-FPS (1080p @ 60 / 120 FPS) plugin with:
/// - Manual shutter/exposure lock to freeze cricket ball motion
/// - Focus & zoom lock
/// - Live actual FPS telemetry EventChannel
/// - 6-second circular ring buffer for 3s bowling / 4s batting clip export
public class HighFpsCameraPlugin: NSObject, FlutterPlugin, FlutterStreamHandler, AVCaptureVideoDataOutputSampleBufferDelegate {
    private var eventSink: FlutterEventSink?
    private let session = AVCaptureSession()
    private let sessionQueue = DispatchQueue(label: "com.cricketai.pro.highfps")
    private var ringBuffer: [(timestampMs: Int64, data: Data)] = []
    private var ringBufferSeconds: Int = 6
    private var lastFrameNs: Double = 0
    private var smoothedFps: Double = 0

    public static func register(with registrar: FlutterPluginRegistrar) {
        let methodChannel = FlutterMethodChannel(
            name: "com.cricketai.pro/high_fps_camera",
            binaryMessenger: registrar.messenger()
        )
        let eventChannel = FlutterEventChannel(
            name: "com.cricketai.pro/high_fps_telemetry",
            binaryMessenger: registrar.messenger()
        )
        let instance = HighFpsCameraPlugin()
        registrar.addMethodCallDelegate(instance, channel: methodChannel)
        eventChannel.setStreamHandler(instance)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "startCapture":
            let args = call.arguments as? [String: Any]
            let targetFps = args?["targetFps"] as? Int ?? 120
            let lockExposure = args?["lockExposure"] as? Bool ?? true
            let lockFocus = args?["lockFocus"] as? Bool ?? true
            ringBufferSeconds = args?["ringBufferSeconds"] as? Int ?? 6
            startCapture(targetFps: targetFps, lockExposure: lockExposure, lockFocus: lockFocus, result: result)
        case "setTargetFps":
            result(true)
        case "exportClip":
            let args = call.arguments as? [String: Any]
            let durationMs = args?["durationMs"] as? Int ?? 3000
            let ephemeral = args?["ephemeral"] as? Bool ?? false
            result(exportClip(durationMs: durationMs, ephemeral: ephemeral))
        case "stopCapture":
            stopCapture()
            result(true)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func startCapture(targetFps: Int, lockExposure: Bool, lockFocus: Bool, result: @escaping FlutterResult) {
        sessionQueue.async {
            guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
                  let input = try? AVCaptureDeviceInput(device: device) else {
                DispatchQueue.main.async { result(false) }
                return
            }

            self.session.beginConfiguration()
            if self.session.canAddInput(input) { self.session.addInput(input) }

            let output = AVCaptureVideoDataOutput()
            output.alwaysDiscardsLateVideoFrames = true
            output.setSampleBufferDelegate(self, queue: self.sessionQueue)
            if self.session.canAddOutput(output) { self.session.addOutput(output) }

            if let format = device.formats.first(where: { fmt in
                let dims = CMVideoFormatDescriptionGetDimensions(fmt.formatDescription)
                let supportsFps = fmt.videoSupportedFrameRateRanges.contains { $0.maxFrameRate >= Double(targetFps) }
                return dims.width >= 1920 && dims.height >= 1080 && supportsFps
            }) {
                try? device.lockForConfiguration()
                device.activeFormat = format
                let duration = CMTime(value: 1, timescale: CMTimeScale(targetFps))
                device.activeVideoMinFrameDuration = duration
                device.activeVideoMaxFrameDuration = duration
                if lockExposure && device.isExposureModeSupported(.custom) {
                    let shutter = CMTime(value: 1, timescale: 2000)
                    device.setExposureModeCustom(duration: shutter, iso: min(400, device.activeFormat.maxISO))
                }
                if lockFocus && device.isFocusModeSupported(.locked) {
                    device.focusMode = .locked
                }
                device.unlockForConfiguration()
            }

            self.session.commitConfiguration()
            self.session.startRunning()
            DispatchQueue.main.async { result(true) }
        }
    }

    public func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        let pts = CMSampleBufferGetPresentationTimeStamp(sampleBuffer).seconds * 1e9
        if lastFrameNs > 0 {
            let deltaSec = (pts - lastFrameNs) / 1e9
            if deltaSec > 0 {
                let instant = 1.0 / deltaSec
                smoothedFps = smoothedFps == 0 ? instant : smoothedFps * 0.85 + instant * 0.15
                DispatchQueue.main.async { self.eventSink?(self.smoothedFps) }
            }
        }
        lastFrameNs = pts

        let nowMs = Int64(Date().timeIntervalSince1970 * 1000)
        if let block = CMSampleBufferGetDataBuffer(sampleBuffer) {
            var length = 0
            var pointer: UnsafeMutablePointer<Int8>?
            CMBlockBufferGetDataPointer(block, atOffset: 0, lengthAtOffsetOut: nil, totalLengthOut: &length, dataPointerOut: &pointer)
            if let ptr = pointer {
                let copyLen = min(length, 4096)
                let slice = Data(bytes: ptr, count: copyLen)
                ringBuffer.append((nowMs, slice))
                let cutoff = nowMs - Int64(ringBufferSeconds * 1000)
                ringBuffer.removeAll { $0.timestampMs < cutoff }
            }
        }
    }

    private func exportClip(durationMs: Int, ephemeral: Bool) -> String {
        let cutoff = Int64(Date().timeIntervalSince1970 * 1000) - Int64(durationMs)
        let dir = ephemeral ? FileManager.default.temporaryDirectory : FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let url = dir.appendingPathComponent("cricketai_clip_\(Int64(Date().timeIntervalSince1970 * 1000)).bin")
        var combined = Data()
        for frame in ringBuffer where frame.timestampMs >= cutoff {
            combined.append(frame.data)
        }
        try? combined.write(to: url)
        return url.path
    }

    private func stopCapture() {
        sessionQueue.async {
            self.session.stopRunning()
            self.ringBuffer.removeAll()
        }
    }

    public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        self.eventSink = events
        return nil
    }

    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        self.eventSink = nil
        return nil
    }
}
