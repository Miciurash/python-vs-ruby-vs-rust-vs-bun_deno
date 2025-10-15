def fibo(n)
  if n <= 1
    return n
  else
    return fibo(n - 1) + fibo(n - 2)
  end
end

label = ARGV[0]
n = ARGV[1].to_i
sum = 0.0

3.times do
  start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  fibo(n)
  finish = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  sum += finish - start
end

puts "%.9f %s" % [sum / 3.0, label]
