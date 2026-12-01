class Inventory
  class << self

    def most_common_value(input)
      sorted_three(input, -1).inject(:*)
    end

    def least_common_value(input)
      sorted_three(input, 1).inject(:*)
    end

    private

    def sorted_three(input, multiplier)
      counts = counts_for(input)
      counts.sort_by { |_, count| count * multiplier }.first(3).map(&:first)
    end

    def counts_for(input)
      counts = Hash.new(0)
      input.each_line do |line|
        value = line.to_i
        counts[value] += 1
      end
      counts
    end
  end
end
