module Day1
  class Main
    attr_accessor :parsed_input

    def initialize(input)
      @parsed_input = input.lines.map(&:chomp).map(&:to_i)
    end

    def top_three
      @parsed_input.group_by { |i| i }.sort_by { |_k, v| v.length }.reverse[0..2].map(&:first)
    end

    def bottom_three
      @parsed_input.group_by { |i| i }.sort_by { |_k, v| v.length }[0..2].map(&:first)
    end

    def part1
      top_three.inject(:*)
    end

    def part2
      bottom_three.inject(:*)
    end
  end
end
