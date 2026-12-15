def fact(n: int) -> int:
    if not isinstance(n, int):
        raise TypeError("Input must be an integer.")
    if n < 0:
        raise ValueError("Factorial is undefined for negative numbers.")
    result = 1
    for i in range(1, n + 1):
        result *= i
    return result


def main():
    user_input = input("Enter an integer to compute its factorial: ")
    try:
        n = int(user_input)
        answer = fact(n)
        print(f"fact({n}) = {answer}")
    except ValueError as e:
        # Handles non-integer strings from int() as well as negative numbers from fact()
        print(f"ValueError: {e}")
    except TypeError as e:
        print(f"TypeError: {e}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")


if __name__ == "__main__":
    main()