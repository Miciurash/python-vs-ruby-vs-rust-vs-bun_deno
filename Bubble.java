import java.util.Random;

public class Bubble {
    static int[] bubble(int[] arr) {
        int n = arr.length;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n - i - 1; j++) {
                if (arr[j] > arr[j + 1]) {
                    int temp = arr[j];
                    arr[j] = arr[j + 1];
                    arr[j + 1] = temp;
                }
            }
        }
        return arr;
    }

    public static void main(String[] args) {
        String label = args[0];
        int n = Integer.parseInt(args[1]);
        Random rand = new Random();
        double sum = 0.0;

        for (int i = 0; i < 3; i++) {
            int[] arr = new int[n];
            for (int k = 0; k < n; k++) {
                arr[k] = rand.nextInt(n);
            }

            long start = System.nanoTime();
            bubble(arr);
            long end = System.nanoTime();
            sum += (end - start) / 1_000_000_000.0;
        }

        System.out.printf("%.9f %s%n", sum / 3.0, label);
    }
}
