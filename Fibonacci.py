def fib(n: int) -> int:
    if not isinstance(n, int):
        raise TypeError("Input must be an integer.")
    if n < 0:
        raise ValueError("Fibonacci is undefined for negative numbers.")
    if n <= 1:
        return n
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, a + b
    return b


def main():
    user_input = input("Enter an integer to compute its Fibonacci number: ")
    try:
        n = int(user_input)
        answer = fib(n)
        print(f"fib({n}) = {answer}")
    except ValueError as e:
        # Handles non-integer strings from int() as well as negative numbers from fib()
        print(f"ValueError: {e}")
    except TypeError as e:
        print(f"TypeError: {e}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")


if __name__ == "__main__":
    main()