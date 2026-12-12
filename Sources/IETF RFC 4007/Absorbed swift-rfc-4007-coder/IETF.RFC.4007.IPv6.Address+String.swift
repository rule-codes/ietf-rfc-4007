#if Coder
    import ASCII
    import IETF_RFC_4291
    import IETF_RFC_5952
    import Byte

    extension IETF.RFC.`4007`.IPv6.Address: CustomStringConvertible {

        public var description: String {
            var text = ""
            IETF.RFC.`4291`.IPv6.Address.Text.Canonical.write(address) {
                text.unicodeScalars.append(Unicode.Scalar($0.underlying))
            }
            if let zone {
                text.unicodeScalars.append(Unicode.Scalar(ASCII.Code.percentSign.underlying))
                text += zone.rawValue
            }
            return text
        }
    }

    extension IETF.RFC.`4007`.IPv6.Address: LosslessStringConvertible {

        public init?(_ description: String) {
            do throws(Error) {
                try self.init(ascii: description.utf8.lazy.map(Byte.init(bitPattern:)))
            } catch {
                return nil
            }
        }
    }

    extension IETF.RFC.`4007`.IPv6.Address: Swift::RawRepresentable {

        public var rawValue: String { description }

        public init?(rawValue: String) {
            self.init(rawValue)
        }
    }
#endif
