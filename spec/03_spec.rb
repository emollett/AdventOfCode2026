require 'rspec'
require_relative 'spec_helper'
require_relative '../03/main'

describe Day3::Main do
  let(:input) { File.read('./03/input.txt').strip }
  let(:test_input) { File.read('./spec/fixtures/03.txt').strip }
  let(:test_input_a) { File.read('./spec/fixtures/03a.txt').strip }

  context 'when using the test data' do
    let(:puzzle) { Day3::Main.new(test_input) }

    it 'parses the input into an array of coordinates' do
      puzzle.parse_to_coordinates
      expect(puzzle.coordinates).to(eq([[0, 0], [4, 0], [0, 4], [4, 4]]))
    end

    it 'knows the size of the puzzle' do
      expect(puzzle.size).to(eq(5))
    end

    it 'checks how many squares a coordinate has' do
      puzzle.parse_to_coordinates
      expect(puzzle.check_coordinate([0, 0])).to eq(1)
      expect(puzzle.check_coordinate([0, 1])).to eq(0)
    end

    it 'checks for all the coordinates' do
      puzzle.parse_to_coordinates
      expect(puzzle.check_all_coordinates).to eq(1)
    end
  end

  context 'when using the alternate test data' do
    let(:puzzle) { Day3::Main.new(test_input_a) }

    it 'checks for all the coordinates' do
      puzzle.parse_to_coordinates
      expect(puzzle.check_all_coordinates).to eq(2)
    end
  end

  context 'when using the real data' do
    let(:puzzle) { Day3::Main.new(input) }
    it 'returns the answer to part 1' do
      expect(puzzle.part1).to eq 281
    end

    it 'returns the answer to part 2' do
      expect(puzzle.part2).to eq nil
    end
  end
end
