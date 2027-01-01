# src/basic/iteration/warehouse.mojo
@fieldwise_init
struct Warehouse:
    var products: List[String]

    def __iter__(self) -> ConveyorBelt:
        return ConveyorBelt(self.products.copy(), 0)


@fieldwise_init
struct ConveyorBelt:
    var products: List[String]
    var index: Int

    def __next__(mut self) raises StopIteration -> String:
        if self.index == len(self.products):
            raise StopIteration()
        self.index += 1
        return self.products[self.index - 1]


def main():
    var warehouse = Warehouse(["tea", "coffee", "biscuits"])
    for product in warehouse:
        print(product)
