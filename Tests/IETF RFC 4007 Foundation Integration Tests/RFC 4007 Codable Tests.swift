#if Coder
    import Foundation
    import IETF_RFC_4007
    import IETF_RFC_4007_Foundation_Integration
    import IETF_RFC_4291
    import Testing

    @Suite
    struct `IETF.RFC.4007.IPv6.Address+Codable Tests` {

        @Test(.timeLimit(.minutes(1)))
        func `a scoped address codes as its address and zone`() async throws {
            let scoped = IETF.RFC.`4007`.IPv6.Address(
                address: IETF.RFC.`4291`.IPv6.Address(0xfe80, 0, 0, 0, 0, 0, 0, 1),
                zone: try IETF.RFC.`4007`.IPv6.Address.Zone("eth0")
            )

            let encoder = JSONEncoder()
            encoder.outputFormatting = .sortedKeys
            let encoded = try encoder.encode(scoped)

            #expect(String(decoding: encoded, as: UTF8.self) == #"{"address":"fe80::1","zone":"eth0"}"#)
            #expect(try JSONDecoder().decode(IETF.RFC.`4007`.IPv6.Address.self, from: encoded) == scoped)
        }

        @Test(.timeLimit(.minutes(1)))
        func `a scoped address without a zone omits the zone key`() async throws {
            let scoped = IETF.RFC.`4007`.IPv6.Address(
                address: IETF.RFC.`4291`.IPv6.Address(0x2001, 0x0db8, 0, 0, 0, 0, 0, 1)
            )

            let encoded = try JSONEncoder().encode(scoped)

            #expect(String(decoding: encoded, as: UTF8.self) == #"{"address":"2001:db8::1"}"#)
            #expect(try JSONDecoder().decode(IETF.RFC.`4007`.IPv6.Address.self, from: encoded) == scoped)
            #expect(try JSONDecoder().decode(IETF.RFC.`4007`.IPv6.Address.self, from: Data(#"{"address":"2001:db8::1","zone":null}"#.utf8)) == scoped)
        }

        @Test(.timeLimit(.minutes(1)))
        func `a zone the text form cannot read back fails to decode`() async throws {
            let encoded = Data(#"{"address":"fe80::1","zone":"eth 0"}"#.utf8)

            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(IETF.RFC.`4007`.IPv6.Address.self, from: encoded)
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `a malformed address fails to decode`() async throws {
            let encoded = Data(#"{"address":"not an address","zone":"eth0"}"#.utf8)

            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(IETF.RFC.`4007`.IPv6.Address.self, from: encoded)
            }
        }
    }
#endif
