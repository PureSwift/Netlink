//
//  SocketAddress.swift
//  
//
//  Created by Alsey Coleman Miller on 4/22/22.
//

#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif
#if canImport(System) && !canImport(Darwin)
import System
#else
import SystemPackage
#endif
import Socket

@frozen
public struct NetlinkSocketAddress: Equatable, Hashable, Sendable, SocketAddress {
        
    public typealias ProtocolID = NetlinkSocketProtocol
    
    public var processID: ProcessID
    
    public var group: CInt
    
    public init(
        processID: ProcessID = .current,
        group: CInt = 0
    ) {
        self.processID = processID
        self.group = group
    }
    
    internal init(_ cValue: CInterop.NetlinkSocketAddress) {
        self.init(
            processID: ProcessID(rawValue: numericCast(cValue.nl_pid)),
            group:  .init(bitPattern: cValue.nl_groups)
        )
    }
    
    public func withUnsafePointer<Result, Error>(
      _ body: (UnsafePointer<CInterop.SocketAddress>, CInterop.SocketLength) throws(Error) -> Result
    ) rethrows -> Result where Error: Swift.Error {

        let socketAddress = CInterop.NetlinkSocketAddress(
            processID: processID,
            group: group
        )
        return try socketAddress.withUnsafePointer(body)
    }

    public static func withUnsafePointer(
        _ pointer: UnsafeMutablePointer<CInterop.SocketAddress>
    ) -> Self {
        return pointer.withMemoryRebound(to: CInterop.NetlinkSocketAddress.self, capacity: 1) { pointer in
            return Self.init(pointer.pointee)
        }
    }

    public static func withUnsafePointer(
        _ body: (UnsafeMutablePointer<CInterop.SocketAddress>, CInterop.SocketLength) throws -> ()
    ) rethrows -> Self {
        var socketAddress = CInterop.NetlinkSocketAddress()
        try socketAddress.withUnsafeMutablePointer(body)
        return Self.init(socketAddress)
    }
}
