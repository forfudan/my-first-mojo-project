# src/advanced/mojo4py/slow_barrel.py
def count_empty_days(rain):
    level = 0.0
    empty_days = 0
    for amount in rain:
        level = min(level + amount, 50.0)  # Not more than 50 liters
        level = max(level - 4.0, 0.0)  # Take 4 liters, if there are any
        if level == 0.0:
            empty_days += 1
    return empty_days
