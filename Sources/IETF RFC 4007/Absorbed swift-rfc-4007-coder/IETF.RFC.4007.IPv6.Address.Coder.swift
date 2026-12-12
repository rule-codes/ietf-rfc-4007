#if Coder
    import ASCII
    public import Byte
    public import Coder
    public import Cursor
    import Parser
    import Serializer

    extension IETF.RFC.`4007`.IPv6.Address {
        public struct Coder<Input: Cursor.`Protocol`<Byte, Never>, Buffer: RangeReplaceableCollection<Byte>>: Coding {
            public init() {}
        }

        public static var coder: Coder<ArraySlice<Byte>, [Byte]> { .init() }
    }

    extension IETF.RFC.`4007`.IPv6.Address.Coder {
        public typealias Output = IETF.RFC.`4007`.IPv6.Address

        public typealias Failure = IETF.RFC.`4007`.IPv6.Address.Error

        @inlinable
        public borrowing func parse(_ input: inout Input) throws(Failure) -> Output {
            let start = input.checkpoint
            var run = Scan.Run()
            Scan.run(&input, into: &run, while: Self.isScopedAddressByte)
            do throws(Failure) {
                if run.overflow.isEmpty {
                    return try IETF.RFC.`4007`.IPv6.Address(ascii: run)
                }
                return try IETF.RFC.`4007`.IPv6.Address(ascii: run.overflow)
            } catch {
                input.seek(to: start)
                throw error
            }
        }

        public borrowing func serialize(_ output: Output, into buffer: inout Buffer) throws(Failure) {
            IETF.RFC.`4007`.IPv6.Address.serialize(output, into: &buffer)
        }

        @usableFromInline
        static func isScopedAddressByte(_ byte: UInt8) -> Bool {
            switch byte {
            case 0x30...0x39, 0x41...0x5A, 0x61...0x7A, 0x25, 0x2D, 0x2E, 0x3A, 0x5F:
                return true

            default:
                return false
            }
        }
    }
#endif
