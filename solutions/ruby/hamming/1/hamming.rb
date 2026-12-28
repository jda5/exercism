module Hamming
  def self.compute(a, b)
    raise ArgumentError unless a.length == b.length

    error_count = 0
    i = 0
    while i < a.length
      error_count += 1 if a[i] != b[i]
      i += 1
    end
    error_count
  end
end