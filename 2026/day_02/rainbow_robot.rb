class RainbowRobot
  RAINBOW = "roygbv".chars.freeze
  OPTIMAL = "rvbgyo".chars.freeze

  class << self
    def distance(colors)
      new(colors).total_distance
    end

    def far_far_away(colors)
      robot = new(colors)
      robot.rearrange_path
      robot.total_distance
    end
  end

  def initialize(path)
    @path = path.chars
    @rainbow = RAINBOW.dup
    @distance = 0
  end

  def total_distance
    @path.each do |color|
      @distance += travel(color)
    end
    @distance
  end

  def rearrange_path
    @path.sort_by! { |color| OPTIMAL.index(color) }
  end

  private

  def travel(color)
    index = @rainbow.index(color)
    return 6 if index.zero?

    @rainbow.rotate!(index)
    index
  end
end
