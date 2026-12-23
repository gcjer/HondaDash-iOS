import Foundation

func cfmotoNegotiationSmoke() throws {
    func body(_ width: UInt16, _ height: UInt16, _ fps: UInt32 = 30, _ codec: UInt32 = 2) -> Data {
        var data = Data(); data.appendLE(width); data.appendLE(height); data.appendLE(fps); data.appendLE(codec); return data
    }
    let five = try PxcConnection.validatedMediaSize(body(800, 386))
    precondition(five.width == 800 && five.height == 386 && five.fps == 30)
    let zeroFive = try PxcConnection.captureConfiguration(body(800, 386, 0))
    precondition(zeroFive.size.fps == 25 && zeroFive.size.height == 386)
    let six = try PxcConnection.validatedMediaSize(body(1024, 515))
    precondition(six.width == 1024 && six.height == 516)
    let zero = try PxcConnection.captureConfiguration(body(1024, 515, 0))
    precondition(zero.size.fps == 30 && zero.size.height == 516)
    let otherEncoder = try PxcConnection.captureConfiguration(body(1024, 515, 30, 1))
    precondition(otherEncoder.encoder == 1)
    let defaultEncoder = try PxcConnection.captureConfiguration(body(800, 386, 30, 0))
    precondition(defaultEncoder.encoder == 2)
    let short = try PxcConnection.captureConfiguration(Data(body(800, 386).prefix(4)))
    precondition(short.size.width == 800 && short.size.height == 386 && short.size.fps == 25 && short.encoder == 2)
    let unusualFPS = try PxcConnection.captureConfiguration(body(800, 386, UInt32.max))
    precondition(unusualFPS.size.fps == 25)
    for invalid in [Data(), Data([0, 4, 0]), body(0, 480), body(65535, 480), body(800, 0)] {
        do { _ = try PxcConnection.validatedMediaSize(invalid); fatalError("Accepted invalid PXC media configuration") }
        catch TailingError.protocolFailure { }
    }
    // PXC 0x10430 定位回包：无定位返回 status=false；有定位包含官方兼容字段。
    let noFix = try TailingProtocol.object(try PxcConnection.gpsReply(nil))
    precondition(noFix["status"] as? Bool == false && noFix["lat"] == nil && noFix["lon"] == nil)
    let fix = PxcGpsFix(latitude: 31.2304, longitude: 121.4737, speed: 12.5,
                        altitude: 8.0, course: 90.0, timestampMilliseconds: 1_700_000_000_000)
    let located = try TailingProtocol.object(try PxcConnection.gpsReply(fix))
    precondition(located["status"] as? Bool == true)
    precondition((located["longitude"] as? Double) == 121.4737 && (located["latitude"] as? Double) == 31.2304)
    precondition((located["lat"] as? Double) == 31.2304 && (located["lon"] as? Double) == 121.4737)
    precondition((located["lit"] as? Double) == 121.4737 && (located["lng"] as? Double) == 121.4737)
    precondition((located["speed"] as? Double) == 12.5 && (located["altitude"] as? Double) == 8.0)
    precondition((located["course"] as? Double) == 90.0 && (located["time"] as? NSNumber)?.int64Value == 1_700_000_000_000)
    for key in ["province", "city", "district", "road", "number", "poiname"] {
        precondition((located[key] as? String) == "", "missing GPS address field \(key)")
    }
    let invalidFix = PxcGpsFix(latitude: 200, longitude: 121, speed: 0, altitude: 0, course: 0, timestampMilliseconds: 0)
    let rejectedFix = try TailingProtocol.object(try PxcConnection.gpsReply(invalidFix))
    precondition(rejectedFix["status"] as? Bool == false)
    print("PASS: 春风媒体配置长度、尺寸、默认帧率、短配置、编码字段兼容、尺寸安全边界与 PXC 定位回包")
}

func zeehoAE6SizeSmoke() throws {
    for height in [480, 488] {
        let size = try Zeeho62MediaSize.negotiate(width: 1024, height: height)
        precondition(size == .standard)
    }
    let ae6 = try Zeeho62MediaSize.negotiate(width: 1024, height: 484)
    precondition(ae6.width == 1024 && ae6.height == 484)
    for (width, height) in [(1024, 515), (1024, 483), (800, 484), (0, 484)] {
        do { _ = try Zeeho62MediaSize.negotiate(width: width, height: height); fatalError("Unsupported legacy size accepted") }
        catch TailingError.protocolFailure { }
    }
    print("PASS: AE6 native 1024×484; old 480/488 mapping; spring/odd sizes isolated")
}
