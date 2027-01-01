# src/basic/matching/drink_orders.mojo
enum Size:
    case small
    case large


union Drink:
    case coffee(Size)
    case tea(Int)
    case water()


def describe(drink: Drink) -> String:
    match drink:
        case .coffee(.small):
            return "a small coffee"
        case .coffee(_):
            return "a large coffee"
        case .tea(sugar):
            return String("a tea with ", sugar, " sugar cubes")
        case .water():
            return "a glass of water"


def main():
    print(describe(Drink.coffee(.small)))
    print(describe(.coffee(.large)))
    print(describe(.tea(2)))
    print(describe(.water()))
