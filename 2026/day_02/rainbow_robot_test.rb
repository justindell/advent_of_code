require "minitest/autorun"
require_relative "rainbow_robot"

class RainbowRobotTest < Minitest::Test
  def test_calculate_robot_distance
    assert_equal 16, RainbowRobot.distance("obbvb")
    assert_equal 11, RainbowRobot.distance("roygbv")
    assert_equal 30, RainbowRobot.distance("vbgyor")
    assert_equal 35, RainbowRobot.distance("vvvvvv")
  end

  def test_calculate_far_far_away
    assert_equal 32,  RainbowRobot.far_far_away("rybryb")
    assert_equal 33,  RainbowRobot.far_far_away("vrvbvg")
    assert_equal 55,  RainbowRobot.far_far_away("groovyyoyo")
    assert_equal 103, RainbowRobot.far_far_away("roygbvroygbvroygbv")
  end
end
