def bubble(arr)
  n = arr.length
  (0...n).each do |i|
    (0...n - i - 1).each do |j|
      if arr[j] > arr[j + 1]
        arr[j], arr[j + 1] = arr[j + 1], arr[j]
      end
    end
  end
  arr
end

label = ARGV[0]
n = ARGV[1].to_i
sum = 0.0

3.times do
  arr = Array.new(n) { rand(n) }
  start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  bubble(arr)
  finish = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  sum += finish - start
end

puts "%.9f %s" % [sum / 3.0, label]
