using System;
using System.Diagnostics;

class Fibo
{
    static int fibo(int n)
    {
        if (n <= 1)
        {
            return n;
        }
        return fibo(n - 1) + fibo(n - 2);
    }

    static void Main(string[] args)
    {
        string label = args[0];
        int n = int.Parse(args[1]);
        double sum = 0.0;

        for (int i = 0; i < 3; i++)
        {
            Stopwatch sw = Stopwatch.StartNew();
            fibo(n);
            sw.Stop();
            sum += sw.Elapsed.TotalSeconds;
        }

        Console.WriteLine($"{(sum / 3.0):F9} {label}");
    }
}
