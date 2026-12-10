module Day4
  class Main
    attr_accessor :parsed_input

    def initialize(input)
      @parsed_input = input.lines.map(&:chomp)
      @instructions = 0
    end

    def shortest_set_length(barcode)
      (1..(barcode.length - 1)).each do |chunk_size|
        chunks = barcode.scan(/.{1,#{chunk_size}}/)
        chunks.map!(&:chars)
        flipped = chunks[0].zip(*chunks[1..])

        flipped.each_with_index do |instruction, i|
          instruction.delete('?')
          instruction.delete(nil)

          break if instruction.uniq.length > 1
          return chunk_size if i == flipped.length - 1
        end
      end
      barcode.length
    end

    def calculate_all_barcodes
      @parsed_input.each do |barcode|
        @instructions += shortest_set_length(barcode)
      end
    end

    def calculate_as_one_barcode
      @parsed_input.join("")
    end

    def part1
      calculate_all_barcodes
      @instructions
    end

    def part2
      shortest_set_length(calculate_as_one_barcode)
    end
  end
end
