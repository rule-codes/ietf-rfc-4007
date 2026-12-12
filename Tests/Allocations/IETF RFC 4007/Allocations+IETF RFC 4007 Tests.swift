#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_4007
    import IETF_RFC_4291
    import Testing

    extension Allocations {
        @Test
        func `IETF RFC 4007 counted by hand`() {
            let linkLocal = IETF.RFC.`4291`.IPv6.Address(0xfe80, 0, 0, 0, 0, 0, 0, 1)
            let zone = try? IETF.RFC.`4007`.IPv6.Address.Zone("eth0")
            let scoped = IETF.RFC.`4007`.IPv6.Address(address: linkLocal, zone: zone)
            Self.record("IETF.RFC.`4007`.IPv6.Address.Zone.init(_:)", expected: 0) {
                Benchmark.consume(try? IETF.RFC.`4007`.IPv6.Address.Zone("eth0"))
            }
            Self.record("IETF.RFC.`4007`.IPv6.Address.Zone.description", expected: 0) {
                Benchmark.consume(zone?.description)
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
    }
#endif
