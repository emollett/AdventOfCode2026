require 'rspec'
require_relative 'spec_helper'
require_relative '../04/main'

describe Day4::Main do
  let(:input) { File.read('./04/input.txt').strip }
  let(:test_input) { File.read('./spec/fixtures/04.txt').strip }

  context 'when using the test data' do
    let(:puzzle) { Day4::Main.new(test_input) }

    it 'gets the shortest set of instructions when they are all letters' do
      expect(puzzle.shortest_set_length('rgbrgbrgbr')).to eq(3)
    end

    it 'gets the shortest set of instructions when there are wildcard characters' do
      expect(puzzle.shortest_set_length('?rv')).to eq(2)
      expect(puzzle.shortest_set_length('o??v???y')).to eq(5)
      expect(puzzle.shortest_set_length('??bg?v??')).to eq(4)
      expect(puzzle.shortest_set_length('??b?????')).to eq(1)
      expect(puzzle.shortest_set_length('???')).to eq(1)
      expect(puzzle.shortest_set_length('vy?r?r')).to eq(6)
    end

    it 'adds up the shortest sets of instructions' do
      expect(puzzle.part1).to eq(16)
    end

  end

  context 'when using the real data' do
    let(:puzzle) { Day4::Main.new(input) }
    it 'returns the answer to part 1' do
      expect(puzzle.part1).to eq 8078
    end

    it 'returns the answer to part 2' do
      expect(puzzle.part2).to eq nil
    end
  end
end
