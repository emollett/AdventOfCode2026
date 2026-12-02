require 'rspec'
require_relative 'spec_helper'
require_relative '../02/main'

describe Day2::Main do
  let(:input) { File.read('./02/input.txt').strip }
  let(:test_input) { File.read('./spec/fixtures/02.txt').strip }

  context 'when using the test data' do
    let(:puzzle) { Day2::Main.new('obbvb') }

    context 'when finding the next waymark' do
      it 'returns 6 when the next one is the same as the current one' do
        expect(puzzle.distance_to_next_waymark('r', 'r')).to eq(6)
      end

      it 'returns the expected number when the next one is between the current one and the end of the waymark index' do
        expect(puzzle.distance_to_next_waymark('r', 'y')).to eq(2)
      end

      it 'returns the expected number when the next one is between the current one and the beginning of the waymark index' do
        expect(puzzle.distance_to_next_waymark('v', 'b')).to eq(5)
      end
    end

    context 'when rearranging the instructions' do
      it 'returns a better order of instructions' do
        puzzle.new_instructions(%w[r r y b r y b])
        expect(puzzle.rearranged_instructions).to eq(%w[r r b b y y])
      end
    end

    it 'finds the expected distances for the input' do
      expect(puzzle.all_distances).to eq([1, 3, 6, 1, 5])
    end

    it 'gets the total distances for the input' do
      expect(puzzle.part1).to eq(16)
    end
    
    context 'when using the txt file input' do
      let(:puzzle) { Day2::Main.new(test_input) }

      it 'gets the total distances for the input' do
        expect(puzzle.part1).to eq(16)
      end
    end

    [['obbvb', 16], ['vbgyor', 30], ['vvvvvv', 35]].each do |input, answer|
      context 'using different test inputs' do
        let(:puzzle) { Day2::Main.new(input) }

        it 'gets the total distances for the input' do
          expect(puzzle.part1).to eq(answer)
        end
      end
    end

  end

  context 'using different test inputs' do
    let(:puzzle) { Day2::Main.new('rybryb') }

    it 'gets the total distances for the input' do
      expect(puzzle.part2).to eq(32)
    end
  end

  context 'when using the real data' do
    let(:puzzle) { Day2::Main.new(input) }
    it 'returns the answer to part 1' do
      expect(puzzle.part1).to eq 3743
    end

    it 'returns the answer to part 2' do
      expect(puzzle.part2).to eq 6241
    end
  end
end
