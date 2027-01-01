# src/advanced/lifetimes/conveyor_belt_append_errors.mojo
@fieldwise_init
struct Warehouse:
    var products: List[String]

    def __iter__(self) -> ConveyorBelt[origin_of(self.products)]:
        return ConveyorBelt(Pointer(to=self.products), 0)


@fieldwise_init
struct ConveyorBelt[origin: Origin]:
    var products: Pointer[List[String], Self.origin]
    var index: Int

    def __next__(mut self) raises StopIteration -> ref[self.products[][0]] String:
        if self.index == len(self.products[]):
            raise StopIteration()
        self.index += 1
        return self.products[][self.index - 1]


def main():
    var warehouse = Warehouse(["tea", "coffee", "biscuits"])
    for product in warehouse:
        warehouse.products.append("more biscuits")
        print(product)
