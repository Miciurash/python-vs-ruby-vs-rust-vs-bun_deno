require 'thread'
require 'benchmark'

def bubble(arr)
  n = arr.length
  (0...n).each do |i|
    (0...(n - i - 1)).each do |j|
      if arr[j] > arr[j + 1]
        arr[j], arr[j + 1] = arr[j + 1], arr[j]
      end
    end
  end
  arr
end

def main(threads, n)
  arr = Array.new(n) { rand(0...n) }

  if threads == 1
    bubble(arr.dup)
  else
    workers = []
    threads.times do
      workers << Thread.new { bubble(arr.dup) }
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
  puts format('%.4f Ruby %s', avg, label)
end
