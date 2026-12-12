#if Coder
    public import ASCII
    public import Binary
    public import Byte
    public import IETF_RFC_4291
    import IETF_RFC_5952
    extension IETF.RFC.`4007`.IPv6.Address: ASCII.Parseable {

        @inlinable
        public init<Bytes: Swift::Collection>(ascii bytes: Bytes) throws(Error)
        where Bytes.Element == Byte {
            guard !bytes.isEmpty else { throw Error.empty }

            guard let percentIndex = bytes.firstIndex(of: ASCII.Code.percentSign.byte) else {
                do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                    self.init(address: try IETF.RFC.`4291`.IPv6.Address(ascii: bytes))
                } catch {
                    throw Error.invalidAddress(error)
                }
                return
            }

            let addressBytes = bytes[..<percentIndex]
            let zoneBytes = bytes[bytes.index(after: percentIndex)...]

            guard !addressBytes.isEmpty else { throw Error.missingAddress }
            guard !zoneBytes.isEmpty else { throw Error.missingZone }

            let address: IETF.RFC.`4291`.IPv6.Address
            do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                address = try IETF.RFC.`4291`.IPv6.Address(ascii: addressBytes)
            } catch {
                throw Error.invalidAddress(error)
            }

            let zone: Zone
            do throws(Zone.Error) {
                zone = try Zone(Self.text(zoneBytes))
            } catch {
                throw Error.invalidZone(error)
            }

            self.init(address: address, zone: zone)
        }
    }

    extension IETF.RFC.`4007`.IPv6.Address {

        @inlinable
        static func text<Bytes: Swift::Collection>(_ bytes: Bytes) -> String where Bytes.Element == Byte {
            guard bytes.allSatisfy({ $0.bitPattern < 0x80 }) else {
                return String(decoding: bytes.lazy.map(\.bitPattern), as: UTF8.self)
            }
            var text = ""
            for byte in bytes {
                text.unicodeScalars.append(Unicode.Scalar(byte.bitPattern))
            }
            return text
        }
    }

    extension IETF.RFC.`4007`.IPv6.Address: ASCII.Serializable, Binary.Serializable {

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ scopedAddress: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == ASCII.Code {
            IETF.RFC.`4291`.IPv6.Address.Text.Canonical.write(scopedAddress.address) { buffer.append($0) }
            if let zone = scopedAddress.zone {
                buffer.append(ASCII.Code.percentSign)
                for byte in zone.description.utf8 { buffer.append(ASCII.Code(byte)) }
            }
        }

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ scopedAddress: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {
            IETF.RFC.`4291`.IPv6.Address.Text.Canonical.write(scopedAddress.address) { buffer.append($0.byte) }
            if let zone = scopedAddress.zone {
                buffer.append(ASCII.Code.percentSign.byte)
                for byte in zone.description.utf8 { buffer.append(Byte(bitPattern: byte)) }
            }
        }
    }
#endif
