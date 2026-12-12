#if Coder
    import ASCII
    import Byte
    public import IETF_RFC_4007
    import IETF_RFC_4291
    import IETF_RFC_5952
    import Serializer

    extension IETF.RFC.`4007`.IPv6.Address: Encodable, Decodable {

        private enum CodingKeys: String, CodingKey {
            case address
            case zone
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let text = try container.decode(String.self, forKey: .address)
            let address: IETF.RFC.`4291`.IPv6.Address
            do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                address = try IETF.RFC.`4291`.IPv6.Address(ascii: text.utf8.lazy.map(Byte.init(bitPattern:)))
            } catch {
                throw DecodingError.dataCorruptedError(
                    forKey: .address,
                    in: container,
                    debugDescription: "\(error)"
                )
            }
            let zone: IETF.RFC.`4007`.IPv6.Address.Zone?
            if let text = try container.decodeIfPresent(String.self, forKey: .zone) {
                do throws(IETF.RFC.`4007`.IPv6.Address.Zone.Error) {
                    zone = try IETF.RFC.`4007`.IPv6.Address.Zone(text)
                } catch {
                    throw DecodingError.dataCorruptedError(
                        forKey: .zone,
                        in: container,
                        debugDescription: "\(error)"
                    )
                }
            } else {
                zone = nil
            }
            self.init(address: address, zone: zone)
        }

        public func encode(to encoder: any Encoder) throws {
            var text = ""
            IETF.RFC.`4291`.IPv6.Address.Text.Canonical.write(address) {
                text.unicodeScalars.append(Unicode.Scalar($0.underlying))
            }

            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(text, forKey: .address)
            try container.encodeIfPresent(zone?.description, forKey: .zone)
        }
    }
#endif
