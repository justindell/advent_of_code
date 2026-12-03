require "minitest/autorun"
require_relative "squares"

class SquaresTest < Minitest::Test
  def test_count_squares
    assert_equal 1, Squares.new("#...#\n.....\n.....\n.....\n#...#\n").standard_count
    assert_equal 1, Squares.new(".#..#\n.....\n.....\n.#..#\n.....\n").standard_count
    assert_equal 1, Squares.new(".....\n.....\n.##..\n.##..\n.....\n").standard_count
    assert_equal 1, Squares.new("#.###\n.##.#\n##.##\n.#.#.\n.##.#\n").standard_count
    assert_equal 2, Squares.new("#..#\n.##.\n.##.\n#..#\n").standard_count
    assert_equal 2, Squares.new("#...#\n.....\n..#.#\n.....\n#.#.#\n").standard_count
    assert_equal 2, Squares.new("#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#\n").standard_count
    assert_equal 2, Squares.new(".##..\n.##.#\n.....\n#.##.\n..##.\n").standard_count
    assert_equal 5, Squares.new("#.#.#\n.....\n#.#.#\n.....\n#.#.#\n").standard_count
    assert_equal 30, Squares.new("#####\n#####\n#####\n#####\n#####\n").standard_count
  end

  def test_count_rotated_squares
    assert_equal 1, Squares.new("#...#\n.....\n.....\n.....\n#...#\n").rotated_count
    assert_equal 1, Squares.new(".#...\n....#\n.....\n#....\n...#.\n").rotated_count
    assert_equal 1, Squares.new("..#..\n.....\n#...#\n.....\n..#..\n").rotated_count
    assert_equal 1, Squares.new("....#..\n.......\n#......\n.......\n......#\n.......\n..#....\n").rotated_count
    assert_equal 6, Squares.new("#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#\n").rotated_count
    assert_equal 6, Squares.new("..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#..\n").rotated_count
    assert_equal 5, Squares.new("#.###\n.##.#\n##.##\n.#.#.\n.##.#\n").rotated_count
    assert_equal 196, Squares.new("#######\n#######\n#######\n#######\n#######\n#######\n#######\n").rotated_count
  end
end
