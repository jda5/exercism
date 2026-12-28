class Matrix
  def initialize(matrix)
    @matrix = matrix.split("\n").map { |row| row.split.map(&:to_i) }
  end

  def row(num)
    @matrix[num - 1]
  end

  def column(num)
    col_idx = num - 1
    @matrix.map { |row| row[col_idx] }
  end
end