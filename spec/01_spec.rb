require 'rspec'
require_relative 'spec_helper'
require_relative '../01/main'

describe Day1::Main do
  let(:input) { File.read('./01/input.txt').strip }
  let(:test_input) { File.read('./spec/fixtures/01.txt').strip }

  context 'when using the test data' do
    let(:puzzle) { Day1::Main.new(test_input) }

    it 'finds the most frequent 3 numbers' do
      expect(puzzle.top_three).to match_array([76, 57, 43])
    end

    it 'multiplies the top 3' do
      expect(puzzle.part1).to eq(186_276)
    end

    it 'finds the least frequent 3 numbers' do
      expect(puzzle.bottom_three).to match_array([45, 78, 55])
    end

    it 'multiplies the bottom 3' do
      expect(puzzle.part2).to eq(193_050)
    end
  end

  context 'when using the real data' do
    let(:puzzle) { Day1::Main.new(input) }

    it 'returns the answer to part 1' do
      expect(puzzle.part1).to eq(236_505_828)
    end

    it 'returns the answer to part 2' do
      expect(puzzle.part2).to eq(275_757_876)
    end
  end
end
