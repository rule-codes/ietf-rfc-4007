#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import IETF_RFC_4007
    import IETF_RFC_4007_Foundation_Integration
    import IETF_RFC_4291
    import Testing

    extension Allocations {
        @Test
        func `IETF RFC 4007 Foundation Integration counted by hand`() throws {
            typealias Address = IETF.RFC.`4007`.IPv6.Address
            let linkLocal = IETF.RFC.`4291`.IPv6.Address(0xfe80, 0, 0, 0, 0, 0, 0, 1)
            let scoped = Address(address: linkLocal, zone: try Address.Zone("eth0"))
            let encoder = PropertyListEncoder()
            let decoder = PropertyListDecoder()
            let data = try encoder.encode(scoped)
            Self.record("IETF.RFC.`4007`.IPv6.Address.encode(to:)", expected: 25) {
                do { Benchmark.consume(try encoder.encode(scoped)) } catch {}
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.init(from:)", expected: 11) {
                do { Benchmark.consume(try decoder.decode(Address.self, from: data)) } catch {}
            }
        }
    }
#endif
