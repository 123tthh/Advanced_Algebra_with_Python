"""Exact polynomial division and Euclidean GCD with Fraction coefficients."""

from fractions import Fraction


def trim(p: list[Fraction]) -> list[Fraction]:
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def polynomial_divmod(a: list[Fraction], b: list[Fraction]):
    a, b = trim(a.copy()), trim(b.copy())
    if b == [0]:
        raise ZeroDivisionError("zero polynomial")
    quotient = [Fraction(0)] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b) and a != [0]:
        degree = len(a) - len(b)
        factor = a[-1] / b[-1]
        quotient[degree] = factor
        for i, coefficient in enumerate(b):
            a[degree + i] -= factor * coefficient
        trim(a)
    return trim(quotient), trim(a)


def polynomial_gcd(a: list[Fraction], b: list[Fraction]) -> list[Fraction]:
    while trim(b.copy()) != [0]:
        _, remainder = polynomial_divmod(a, b)
        a, b = b, remainder
    leading = a[-1]
    return [coefficient / leading for coefficient in a]


p = list(map(Fraction, [-1, 0, 0, 1]))  # x^3 - 1
q = list(map(Fraction, [-1, 0, 1]))     # x^2 - 1
gcd = polynomial_gcd(p, q)
assert gcd == [Fraction(-1), Fraction(1)]
print("gcd coefficients (ascending powers) =", gcd)
