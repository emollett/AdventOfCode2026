module Day2
  class Main
    attr_accessor :parsed_input

    def initialize(input)
      @parsed_input = input.chars
      @waymarks = %w[r o y g b v]
    end

    def distance_to_next_waymark(current_waymark, next_waymark)
      return 6 if current_waymark == next_waymark

      distance = @waymarks.find_index(next_waymark) - @waymarks.find_index(current_waymark)

      return 6 + distance if distance.negative?

      distance
    end

    def all_distances
      ['r', *@parsed_input].each_cons(2).map { |a, b| distance_to_next_waymark(a, b) }
    end

    def part1
      all_distances.sum
    end

    def part2
      nil
    end
  end
end
