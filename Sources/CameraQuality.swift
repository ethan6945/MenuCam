import AVFoundation

enum CameraQuality {
    static func score(width: Int32, height: Int32, minFPS: Double, maxFPS: Double) -> (Int, Double)? {
        let fps = min(30, maxFPS)
        guard (1280...3840).contains(width), (720...2160).contains(height),
              fps >= 23.9, fps >= minFPS else { return nil }
        return (Int(width) * Int(height), fps)
    }

    // Call inside beginConfiguration after connecting both input and output.
    static func apply(to session: AVCaptureSession, camera: AVCaptureDevice) {
        var best: (format: AVCaptureDevice.Format, score: (Int, Double), duration: CMTime)?
        for format in camera.formats {
            let size = CMVideoFormatDescriptionGetDimensions(format.formatDescription)
            for range in format.videoSupportedFrameRateRanges {
                guard let rank = score(width: size.width, height: size.height,
                                       minFPS: range.minFrameRate, maxFPS: range.maxFrameRate),
                      best == nil || rank > best!.score else { continue }
                let duration = range.maxFrameRate <= 30 ? range.minFrameDuration : CMTime(value: 1, timescale: 30)
                best = (format, rank, duration)
            }
        }
        if let best, (try? camera.lockForConfiguration()) != nil {
            defer { camera.unlockForConfiguration() }
            camera.activeFormat = best.format
            camera.activeVideoMinFrameDuration = best.duration
            return
        }
        let presets: [AVCaptureSession.Preset] = [.hd1920x1080, .hd1280x720, .high]
        if let preset = presets.first(where: session.canSetSessionPreset) {
            session.sessionPreset = preset
        }
    }
}
