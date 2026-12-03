module Day3
  class Main
    attr_accessor :parsed_input, :coordinates, :size

    def initialize(input)
      @parsed_input = input.lines.map(&:chomp)
      @coordinates = []
      @size = @parsed_input[0].length
    end

    def parse_to_coordinates
      @parsed_input.each_with_index do |line, y|
        line.chars.each_with_index do |char, x|
          @coordinates.push([x, y]) if char == '#'
        end
      end
    end

    def check_coordinate(coordinate)
      x = coordinate[0]
      y = coordinate[1]
      squares = 0
      (1..((@size - 1) - coordinate[0])).each do |i|
        if @coordinates.include?([x + i, y]) && @coordinates.include?([x, y + i]) && @coordinates.include?([x + i, y + i])
          squares += 1
        end
      end
      squares
    end

    def check_all_coordinates
      total_squares = 0
      @coordinates.each do |coord|
        total_squares += check_coordinate(coord)
      end
      total_squares
    end

    def part1
      parse_to_coordinates
      check_all_coordinates
    end

    def part2
      nil
    end
  end
end
