using System;
using System.Diagnostics;

class Bubble
{
    static int[] bubble(int[] arr)
    {
        int n = arr.Length;
        for (int i = 0; i < n; i++)
        {
            for (int j = 0; j < n - i - 1; j++)
            {
                if (arr[j] > arr[j + 1])
                {
                    int temp = arr[j];
                    arr[j] = arr[j + 1];
                    arr[j + 1] = temp;
                }
            }
        }
        return arr;
    }

    static void Main(string[] args)
    {
        string label = args[0];
        int n = int.Parse(args[1]);
        Random rand = new Random();
        double sum = 0.0;

        for (int i = 0; i < 3; i++)
        {
            int[] arr = new int[n];
            for (int k = 0; k < n; k++)
            {
                arr[k] = rand.Next(n);
            }

            Stopwatch sw = Stopwatch.StartNew();
            bubble(arr);
            sw.Stop();
            sum += sw.Elapsed.TotalSeconds;
        }

        Console.WriteLine($"{(sum / 3.0):F9} {label}");
    }
}
