import AVFoundation
import CoreGraphics

/// Converts a point in *preview* space into the space `AVCaptureDevice`
/// expects for `focusPointOfInterest` and `exposurePointOfInterest`.
///
/// Preview space is what the user sees and taps: `(0,0)` is its top-left
/// corner, `(1,1)` its bottom-right. The device's point of interest is
/// expressed in sensor space, which is fixed to the device held in landscape
/// with the home button on the right — so in portrait the two spaces differ
/// by a 90 degree rotation, and the front camera adds a horizontal flip.
///
/// The plugin renders the camera into a texture rather than an
/// `AVCaptureVideoPreviewLayer`, so `captureDevicePointConverted(from:)` is
/// not available and the rotation is applied here. The `orientation` passed
/// in is the same `AVCaptureVideoOrientation` that is applied to the video
/// connection, which keeps this mapping consistent with the frames the user
/// is looking at.
enum FocusPointMapper {
    static func devicePoint(
        preview: CGPoint,
        orientation: AVCaptureVideoOrientation,
        mirrored: Bool
    ) -> CGPoint {
        let x = mirrored ? 1.0 - preview.x : preview.x
        let y = preview.y

        switch orientation {
        case .portrait:
            return CGPoint(x: y, y: 1.0 - x)
        case .portraitUpsideDown:
            return CGPoint(x: 1.0 - y, y: x)
        case .landscapeRight:
            return CGPoint(x: x, y: y)
        case .landscapeLeft:
            return CGPoint(x: 1.0 - x, y: 1.0 - y)
        @unknown default:
            return CGPoint(x: y, y: 1.0 - x)
        }
    }
}
