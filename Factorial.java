import java.util.Scanner;

public class Factorial {
    public static int fact(int n) {
        if (n < 0) {
            throw new IllegalArgumentException("Factorial is undefined for negative numbers.");
        }
        int result = 1;
        for (int i = 1; i <= n; i++) {
            result = Math.multiplyExact(result, i);
        }
        return result;
    }

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("Enter an integer to compute its factorial: ");

        try {
            if (!scanner.hasNextInt()) {
                throw new IllegalArgumentException("Input must be a valid integer.");
            }
            int n = scanner.nextInt();
            int answer = fact(n);
            System.out.println("fact(" + n + ") = " + answer);
        } catch (IllegalArgumentException e) {
            System.out.println("Input Error: " + e.getMessage());
        } catch (ArithmeticException e) {
            System.out.println("Overflow Error: 32-bit integer overflow occurred (" + e.getMessage() + ").");
        } catch (Exception e) {
            System.out.println("Unexpected Error: " + e.getMessage());
        } finally {
            scanner.close();
        }
    }
}