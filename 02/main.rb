module Day2
  class Main
    attr_accessor :parsed_input, :rearranged_instructions

    def initialize(input)
      @parsed_input = input.chars
      @waymarks = %w[r o y g b v]
      @best_instructions = {
        r: %w[r v b g y o],
        o: %w[o r v b g y],
        y: %w[y o r v b g],
        g: %w[g y o r v b],
        b: %w[b g y o r v],
        v: %w[v b g y o r]
      }
      @rearranged_instructions = []
    end

    def new_instructions(old_instructions)
      last_instruction = rearrange_instructions(old_instructions)

      @rearranged_instructions = @rearranged_instructions.drop(1).insert(-1, last_instruction[0])
    end

    def rearrange_instructions(old_instructions)
      instruction = old_instructions[0]

      best_next_instructions = @best_instructions[instruction.to_sym]

      best_next_instructions.each do |best|
        next unless old_instructions.drop(1).include?(best)

        old_instructions = old_instructions.drop(1)
        @rearranged_instructions.push(instruction)
        old_instructions.delete_at(old_instructions.index(best))
        old_instructions.insert(0, best)
        return old_instructions if old_instructions.size < 2

        break
      end

      rearrange_instructions(old_instructions) if old_instructions.length > 1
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
      new_instructions(['r', *@parsed_input])
      @parsed_input = @rearranged_instructions
      all_distances.sum
    end
  end
end
