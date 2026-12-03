require_relative "squares"

squares = Squares.new(File.read("input.txt"))
puts squares.standard_count
puts squares.rotated_count
