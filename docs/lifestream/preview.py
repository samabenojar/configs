# Materia key. Five colours, each with one job:
#   green  Magic        strings, fields, attributes (most common)
#   blue   Support      function and method calls
#   purple Independent  keywords and control flow
#   yellow Command      types, constants, numbers
#   red    Summon       exception keywords only (rarest)
from dataclasses import dataclass

LIMIT = 10


@dataclass
class Order:
    name: str
    total: int


def describe(order: Order) -> str:
    label = f"{order.name}: {order.total}"
    if order.total > LIMIT:
        label = label.upper()
    return label


def load(orders: list) -> list:
    results = []
    for order in orders:
        try:
            results.append(describe(order))
        except ValueError:
            raise
    return results
