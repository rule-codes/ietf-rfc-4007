#if Coder
    public import Byte

    extension Scan {

        @usableFromInline
        struct Run {
            @usableFromInline
            var storage = InlineArray<64, Byte>(repeating: Byte(bitPattern: 0))

            @usableFromInline
            var count = 0

            @usableFromInline
            var overflow: [Byte] = []

            @inlinable
            init() {}
        }
    }

    extension Scan.Run: RandomAccessCollection {

        @inlinable
        var startIndex: Int { 0 }

        @inlinable
        var endIndex: Int { count }

        @inlinable
        subscript(position: Int) -> Byte { storage[position] }

        @inlinable
        mutating func append(_ byte: Byte) {
            if overflow.isEmpty && count < storage.count {
                storage[count] = byte
                count += 1
                return
            }
            if overflow.isEmpty {
                overflow.append(contentsOf: self)
            }
            overflow.append(byte)
        }
    }
#endif
