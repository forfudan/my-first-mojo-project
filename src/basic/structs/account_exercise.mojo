# src/basic/structs/account_exercise.mojo
struct Account:
    var transactions: List[Int]

    def __init__(out self):
        self.transactions = []

    def deposit(mut self, amount: Int):
        self.transactions.append(amount)

    def withdraw(mut self, amount: Int) raises:
        if amount > self.balance():
            raise Error("There is not enough money")
        self.transactions.append(-amount)

    def balance(self) -> Int:
        var total = 0
        for transaction in self.transactions:
            total += transaction
        return total


def main() raises:
    var account = Account()
    account.deposit(100)
    account.withdraw(30)
    print(account.balance(), account.transactions)
    try:
        account.withdraw(200)
    except e:
        print(e)
