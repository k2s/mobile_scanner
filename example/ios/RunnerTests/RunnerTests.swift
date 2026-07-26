import AVFoundation
import Flutter
import UIKit
import XCTest

@testable import mobile_scanner

// This demonstrates a simple unit test of the Swift portion of this plugin's implementation.
//
// See https://developer.apple.com/documentation/xctest for more information about using XCTest.

class RunnerTests: XCTestCase {

  // TODO: this test was left as-is from the template, but it obviuosly fails for now.
  // Add new tests later.
  /*
  func testGetPlatformVersion() {
    let plugin = MobileScannerPlugin()

    let call = FlutterMethodCall(methodName: "getPlatformVersion", arguments: [])

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertEqual(result as! String, "iOS " + UIDevice.current.systemVersion)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }*/

  func testPortraitRotatesPreviewPointIntoSensorSpace() {
    // Top-left of what the user sees, phone upright.
    let topLeft = FocusPointMapper.devicePoint(
      preview: CGPoint(x: 0, y: 0), orientation: .portrait, mirrored: false)
    XCTAssertEqual(topLeft.x, 0, accuracy: 0.0001)
    XCTAssertEqual(topLeft.y, 1, accuracy: 0.0001)

    // Bottom-right of the preview.
    let bottomRight = FocusPointMapper.devicePoint(
      preview: CGPoint(x: 1, y: 1), orientation: .portrait, mirrored: false)
    XCTAssertEqual(bottomRight.x, 1, accuracy: 0.0001)
    XCTAssertEqual(bottomRight.y, 0, accuracy: 0.0001)
  }

  func testCentreIsInvariant() {
    for orientation in [AVCaptureVideoOrientation.portrait, .portraitUpsideDown,
                        .landscapeLeft, .landscapeRight] {
      let centre = FocusPointMapper.devicePoint(
        preview: CGPoint(x: 0.5, y: 0.5), orientation: orientation, mirrored: false)
      XCTAssertEqual(centre.x, 0.5, accuracy: 0.0001)
      XCTAssertEqual(centre.y, 0.5, accuracy: 0.0001)
    }
  }

  func testLandscapeRightIsIdentity() {
    let p = FocusPointMapper.devicePoint(
      preview: CGPoint(x: 0.25, y: 0.75), orientation: .landscapeRight, mirrored: false)
    XCTAssertEqual(p.x, 0.25, accuracy: 0.0001)
    XCTAssertEqual(p.y, 0.75, accuracy: 0.0001)
  }

  func testMirroringFlipsTheHorizontalAxisFirst() {
    let p = FocusPointMapper.devicePoint(
      preview: CGPoint(x: 0, y: 0), orientation: .portrait, mirrored: true)
    XCTAssertEqual(p.x, 0, accuracy: 0.0001)
    XCTAssertEqual(p.y, 0, accuracy: 0.0001)
  }

}
