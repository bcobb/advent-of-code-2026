module Four
  class Main
    def self.from_input(input)
      barcodes = input.lines.map(&:strip).map { |line| line.chars.to_a }

      new(barcodes)
    end

    def initialize(barcodes)
      @barcodes = barcodes
    end

    def part_one
      @barcodes.sum { |barcode| find_barcode_length(barcode) }
    end

    def part_two
      find_barcode_length(@barcodes.reduce(&:+))
    end

    def find_barcode_length(barcode)
      length_guess = 1

      loop do
        if length_guess > barcode.length
          raise "Too many loops"
        end

        check_result = check_guess(barcode, length_guess)

        if check_result.all? { |r| r == true }
          break
        end

        length_guess += 1
      end

      length_guess
    end

    def check_guess(barcode, length)
      maybe_pattern = barcode[0...length]
      rest = barcode[length..]

      check_result = rest.map.with_index do |color, index|
        pattern_index = index % maybe_pattern.length
        must_repeat = maybe_pattern[pattern_index]

        if must_repeat == "?"
          maybe_pattern[pattern_index] = color
          true
        else
          color == "?" || must_repeat == color
        end
      end

      check_result
    end
  end
end

if $0 == __FILE__
  puts(Four::Main.from_input(File.read(ARGV[0])).part_one)
  puts(Four::Main.from_input(File.read(ARGV[0])).part_two)
end
