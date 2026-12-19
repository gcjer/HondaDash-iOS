import Foundation

/// Opt-in foreground discovery. An open port alone is never accepted as a PXC instrument.
enum PxcAutoStartProbe {
    struct Outcome {
        let verified: Bool
        let detail: String
    }

    static func verify(localIP: String, targetIP: String, port: UInt16 = 10930) -> Bool {
        check(localIP: localIP, targetIP: targetIP, port: port).verified
    }

    static func check(localIP: String, targetIP: String, port: UInt16 = 10930) -> Outcome {
        do {
            let socket = try TailingSocket.create()
            defer { socket.close() }
            try socket.connect(localIP: localIP, remoteIP: targetIP, port: port, timeout: 0.6)
            let payload = try TailingProtocol.json(["phoneType": "Android", "packageName": Bundle.main.bundleIdentifier ?? "CarWithin"])
            try socket.write(TailingProtocol.control(0x70000010, payload: payload))
            let reply = try TailingProtocol.readControl { count in
                guard count <= 1024 else { throw TailingError.protocolFailure("探测应答过长") }
                return try socket.readExactly(count, timeout: 0.6)
            }
            guard reply.command == 0x70000011 else {
                let command = String(reply.command, radix: 16)
                return Outcome(verified: false, detail: CWL("应答命令不符：0x{1}", [command]))
            }
            let status = try TailingProtocol.object(reply.payload)["status"] as? Bool
            guard status == true else {
                return Outcome(verified: false, detail: CWL("仪表返回 status={1}", [String(describing: status)]))
            }
            return Outcome(verified: true, detail: "")
        } catch {
            return Outcome(verified: false, detail: error.localizedDescription)
        }
    }
}
