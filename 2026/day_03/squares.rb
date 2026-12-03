class Squares
  def initialize(input)
    grid = input.split("\n").map { |line| line.chars }
    @coordinates = Set.new(coordinates(grid))
  end

  def standard_count
    @coordinates.group_by(&:first).sum do |row, points|
      points.combination(2).count do |(r1, c1), (r2, c2)|
        length = c2 - c1
        @coordinates.include?([r1 + length, c1]) && @coordinates.include?([r2 + length, c2])
      end
    end
  end

  def rotated_count
    @coordinates.to_a.combination(2).sum do |(r1, c1), (r2, c2)|
      row_length = r2 - r1
      col_length = c2 - c1
      [[-col_length, row_length], [col_length, -row_length]].count do |rotate_row, rotate_col|
        @coordinates.include?([r1 + rotate_row, c1 + rotate_col]) && @coordinates.include?([r2 + rotate_row, c2 + rotate_col])
      end
    end / 4
  end

  private

    def coordinates(grid)
      trees = []
      grid.each_with_index do |row, i|
        row.each_with_index do |col, j|
          trees << [ i, j ] if col == "#"
        end
      end
      trees
    end
end
