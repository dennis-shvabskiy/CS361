import java.util.Scanner;

public class Fibonacci {

    public static int fib(int n) {
        if (n < 0) {
            throw new IllegalArgumentException("Fibonacci is undefined for negative numbers.");
        }
        if (n <= 1) return n;

        int a = 0, b = 1;
        for (int i = 2; i <= n; i++) {
            int temp = Math.addExact(a, b);
            a = b;
            b = temp;
        }
        return b;
    }

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("Enter an integer to compute its Fibonacci number: ");

        try {
            if (!scanner.hasNextInt()) {
                throw new IllegalArgumentException("Input must be a valid integer.");
            }
            int n = scanner.nextInt();
            int answer = fib(n);
            System.out.println("fib(" + n + ") = " + answer);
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