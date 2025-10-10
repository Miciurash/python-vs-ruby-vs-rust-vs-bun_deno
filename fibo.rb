require 'thread'
require 'benchmark'

def fibo(n)
  return n if n <= 1
  fibo(n - 1) + fibo(n - 2)
end

def main(threads, n)
  if threads == 1
    fibo(n)
  else
    workers = []
    threads.times do
      workers << Thread.new { fibo(n) }
    end
    workers.each(&:join)
  end
end

if __FILE__ == $0
  label = ARGV[0]
  threads = ARGV[1].to_i
  n = ARGV[2].to_i

  total_time = 0.0
  3.times do
    time = Benchmark.realtime do
      main(threads, n)
    end
    total_time += time
  end

  avg = total_time / 3.0
  puts format('%.4f %s', avg, label)
end
