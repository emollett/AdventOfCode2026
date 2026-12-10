require 'rspec'
require_relative 'spec_helper'
require_relative '../0X/main'

describe DayX::Main do
  let(:input) { File.read('./0X/input.txt').strip }
  let(:test_input) { File.read('./spec/fixtures/0X.txt').strip }

  context 'when using the test data' do
    let(:puzzle) { DayX::Main.new(test_input) }
  end

  context 'when using the real data' do
    let(:puzzle) { DayX::Main.new(input) }
    it 'returns the answer to part 1' do
      expect(puzzle.part1).to eq nil
    end

    it 'returns the answer to part 2' do
      expect(puzzle.part2).to eq nil
    end
  end
end
