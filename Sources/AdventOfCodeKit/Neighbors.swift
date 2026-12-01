public struct Neighbors<let size: Int>: RandomAccessCollection, Sendable {
    @usableFromInline
    var storage: InlineArray<size, Point>

    @inlinable
    @inline(always)
    init(_ storage: InlineArray<size, Point>) {
        self.storage = storage
    }

    @inlinable
    public var startIndex: Int { 0 }

    @inlinable
    public var endIndex: Int { size }

    @inlinable
    @inline(always)
    public subscript(position: Int) -> Point {
        storage[position]
    }
}
