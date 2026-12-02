require_relative "rainbow_robot"

puts RainbowRobot.distance(File.read("input.txt").chomp)
puts RainbowRobot.far_far_away(File.read("input.txt").chomp)
