module One
  class Main
    def self.id_frequency(input)
      input.lines.map { |line| line.strip.to_i }.tally.sort_by(&:last).to_a
    end

    def self.part_one(input)
      id_frequency(input).last(3).map(&:first).reduce(&:*)
    end

    def self.part_two(input)
      id_frequency(input).first(3).map(&:first).reduce(&:*)
    end
  end
end

if $0 == __FILE__
  input = File.read(ARGV[0])
  puts One::Main.part_one(input)
  puts One::Main.part_two(input)
end
