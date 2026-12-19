@main
struct CameraQualityTests {
    static func main() {
        func score(_ w: Int32, _ h: Int32, _ rate: Double) -> (Int, Double)? {
            CameraQuality.score(width: w, height: h, minFPS: 15, maxFPS: rate)
        }
        let hd = score(1280, 720, 30)!
        let full = score(1920, 1080, 60)!
        let qhd = score(2560, 1440, 30)!
        let uhd = score(3840, 2160, 23.976)!
        precondition(full > hd && qhd > full && uhd > qhd)
        precondition(full.1 == 30 && score(3840, 2160, 30)! > uhd)
        precondition(score(3840, 2160, 15) == nil && score(7680, 4320, 30) == nil)
        precondition(CameraQuality.score(width: 1920, height: 1080, minFPS: 60, maxFPS: 60) == nil)
        print("PASS: camera format ranking and frame rate limits")
    }
}
