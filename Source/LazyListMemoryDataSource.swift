//
//
//

import Foundation

public class LazyListMemoryDataSource<ResultType> {

    public struct Changes {

        public let updatedDataItems: [(index: Int, dataItem: ResultType)]
        public let insertedDataItems: [(index: Int, dataItem: ResultType)]
        public let deletedIndexes: [Int]
        public let movedIndexes: [(fromIndex: Int, toIndex: Int)]

        public var isEmpty: Bool {
            return updatedDataItems.isEmpty && insertedDataItems.isEmpty && deletedIndexes.isEmpty && movedIndexes.isEmpty
        }

        public init(updatedDataItems: [(index: Int, dataItem: ResultType)],
                    insertedDataItems: [(index: Int, dataItem: ResultType)],
                    deletedIndexes: [Int],
                    movedIndexes: [(fromIndex: Int, toIndex: Int)]) {
            self.updatedDataItems = updatedDataItems
            self.insertedDataItems = insertedDataItems
            self.deletedIndexes = deletedIndexes
            self.movedIndexes = movedIndexes
        }

    }

    public var didChange: (() -> Void)?

    public private(set) var items: [LazyListDataSourceItem] = []

    public private(set) var dataItems: [ResultType] = []

    // MARK: - Initialization

    public init(dataItems: [ResultType]) {
        self.dataItems = dataItems
        self.items = (0..<dataItems.count).map({ _ in LazyListDataSourceItem() })
    }

    // MARK: - Public

    public func dataItem(item: LazyListDataSourceItem) -> ResultType? {
        guard let index = index(item: item),
              index >= 0 && index < dataItems.count
        else {
            return nil
        }
        return dataItems[index]
    }

    public func index(item: LazyListDataSourceItem) -> Int? {
        return items.firstIndex(of: item)
    }

    public func isLast(item: LazyListDataSourceItem) -> Bool {
        if items.isEmpty {
            return false
        } else {
            return item == items[items.count - 1]
        }
    }

    public func setDataItems(_ newDataItems: [ResultType]) {
        dataItems.removeAll()
        items.removeAll()
        dataItems.append(contentsOf: newDataItems)
        for _ in 0..<newDataItems.count {
            items.append(LazyListDataSourceItem())
        }
        didChange?()
    }

    public func appendDataItems(_ newDataItems: [ResultType]) {
        dataItems.append(contentsOf: newDataItems)
        for _ in 0..<newDataItems.count {
            items.append(LazyListDataSourceItem())
        }
        didChange?()
    }

    public func applyChanges(_ changes: Changes) {
        guard !changes.isEmpty else {
            return
        }
        for updatedDataItem in changes.updatedDataItems {
            if updatedDataItem.index < dataItems.count {
                dataItems[updatedDataItem.index] = updatedDataItem.dataItem
            }
        }
        for insertedDataItem in changes.insertedDataItems.sorted(by: { $0.index < $1.index }) {
            if insertedDataItem.index <= dataItems.count && insertedDataItem.index <= items.count {
                items.insert(LazyListDataSourceItem(), at: insertedDataItem.index)
                dataItems.insert(insertedDataItem.dataItem, at: insertedDataItem.index)
            }
        }
        for index in changes.deletedIndexes.sorted(by: { $0 > $1 }) {
            if index < dataItems.count && index < items.count {
                items.remove(at: index)
                dataItems.remove(at: index)
            }
        }
        for movedIndexes in changes.movedIndexes {
            items.move(fromOffsets: IndexSet(integer: movedIndexes.fromIndex), toOffset: movedIndexes.toIndex)
            dataItems.move(fromOffsets: IndexSet(integer: movedIndexes.fromIndex), toOffset: movedIndexes.toIndex)
        }
        didChange?()
    }

}
