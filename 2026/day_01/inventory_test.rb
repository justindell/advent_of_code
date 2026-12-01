require "minitest/autorun"
require_relative "inventory"

class InventoryTest < Minitest::Test
  def test_calculate_most_common_value
    assert_equal 186276, Inventory.most_common_value(sample_input)
  end

  def test_calculate_least_common_value
    assert_equal 193050, Inventory.least_common_value(sample_input)
  end

  private

    def sample_input
      <<~INPUT
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
      INPUT
    end
end
