#if Coder
    public import Byte
    public import Cursor

    @usableFromInline
    enum Scan {
    }

    extension Scan {
        @inlinable
        static func run<Input: Cursor.`Protocol`<Byte, Never>>(
            _ input: inout Input,
            into run: inout Run,
            while predicate: (UInt8) -> Bool
        ) {
            while true {
                let mark = input.checkpoint
                guard let byte = input.next(), predicate(byte.bitPattern) else {
                    input.seek(to: mark)
                    return
                }
                run.append(byte)
            }
        }
    }
#endif
