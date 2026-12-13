#if (os(macOS) || os(Linux)) && !DEBUG
    import ASCII
    import Benchmark
    import Byte
    import IETF_RFC_4007
    import IETF_RFC_4291
    import Testing

    extension Allocations {
        @Test
        func `IETF RFC 4007 counted by hand`() throws {
            let linkLocal = IETF.RFC.`4291`.IPv6.Address(0xfe80, 0, 0, 0, 0, 0, 0, 1)
            let zone = try IETF.RFC.`4007`.IPv6.Address.Zone("eth0")
            let scoped = IETF.RFC.`4007`.IPv6.Address(address: linkLocal, zone: zone)
            Self.record("IETF.RFC.`4007`.IPv6.Address.Zone.init(_:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`4007`.IPv6.Address.Zone("eth0")) } catch {}
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.Zone.description", expected: 0) {
                Benchmark.consume(zone.description)
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.init(address:zone:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`4007`.IPv6.Address(address: linkLocal, zone: zone))
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.requiresZone", expected: 0) {
                Benchmark.consume(scoped.requiresZone)
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.isProperlyScoped", expected: 0) {
                Benchmark.consume(scoped.isProperlyScoped)
            }
        }

        @Test
        func `IETF RFC 4007 text counted by hand`() throws {
            typealias Address = IETF.RFC.`4007`.IPv6.Address
            let linkLocal = IETF.RFC.`4291`.IPv6.Address(0xfe80, 0, 0, 0, 0, 0, 0, 1)
            let zone = try Address.Zone("eth0")
            let scoped = Address(address: linkLocal, zone: zone)
            let text = [Byte](utf8: "fe80::1%eth0")
            var codes: [ASCII.Code] = []
            codes.reserveCapacity(64)
            var bytes: [Byte] = []
            bytes.reserveCapacity(64)
            Self.record("IETF.RFC.`4007`.IPv6.Address.init(ascii:)", expected: 0) {
                do { Benchmark.consume(try Address(ascii: text)) } catch {}
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.init(_:)", expected: 0) {
                Benchmark.consume(Address("fe80::1%eth0"))
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.init(rawValue:)", expected: 0) {
                Benchmark.consume(Address(rawValue: "fe80::1%eth0"))
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.description", expected: 1) {
                Benchmark.consume(scoped.description)
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.rawValue", expected: 1) {
                Benchmark.consume(scoped.rawValue)
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.serialize(_:into:)", expected: 0) {
                codes.removeAll(keepingCapacity: true)
                Address.serialize(scoped, into: &codes)
                bytes.removeAll(keepingCapacity: true)
                Address.serialize(scoped, into: &bytes)
                Benchmark.consume(codes.count + bytes.count)
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.Coder.init()", expected: 0) {
                Benchmark.consume(Address.Coder<ArraySlice<Byte>, [Byte]>())
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.Coder.parse(_:)", expected: 0) {
                var input = text[...]
                do { Benchmark.consume(try Address.coder.parse(&input)) } catch {}
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.Coder.serialize(_:into:)", expected: 0) {
                bytes.removeAll(keepingCapacity: true)
                do { try Address.coder.serialize(scoped, into: &bytes) } catch {}
                Benchmark.consume(bytes.count)
            }
        }
    }
#endif
