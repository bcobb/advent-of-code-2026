module One
  class Main
    def self.run(input_path)
      solve(File.read(input_path))
    end

    def self.solve(input)
      input.lines.map { |line| line.strip.to_i }.tally.sort_by(&:last).to_a.last(3).map(&:first).reduce(&:*)
    end
  end
end

if $0 == __FILE__
  puts One::Main.run(ARGV[0])
end
