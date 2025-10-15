public class Fibo {
    static int fibo(int n) {
        if (n <= 1) {
            return n;
        }
        return fibo(n - 1) + fibo(n - 2);
    }

    public static void main(String[] args) {
        String label = args[0];
        int n = Integer.parseInt(args[1]);
        double sum = 0.0;

        for (int i = 0; i < 3; i++) {
            long start = System.nanoTime();
            fibo(n);
            long end = System.nanoTime();
            sum += (end - start) / 1_000_000_000.0;
        }

        System.out.printf("%.9f %s%n", sum / 3.0, label);
    }
}
