require_relative "inventory"

puts Inventory.most_common_value(File.read("input.txt"))
puts Inventory.least_common_value(File.read("input.txt"))
