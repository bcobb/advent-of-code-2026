module Five
  class Main
    class Append
      def initialize(arg)
        @arg = arg
      end

      def call(value)
        value.append(@arg)
      end

      def inspect
        "[#{@arg}]"
      end
    end

    class Multiply
      def initialize(arg)
        @arg = arg
      end

      def call(value)
        value * @arg
      end

      def inspect
        "[*#{@arg}]"
      end
    end

    class Divide
      def initialize(arg)
        @arg = arg
      end

      def call(value)
        value / @arg
      end

      def inspect
        "[/#{@arg}]"
      end
    end

    class Replacement
      def initialize(match, replacement)
        @match = match
        @replacement = replacement
      end

      def call(value)
        value.gsub!(@match, @replacement)
      end

      def inspect
        "[#{@match}->#{@replacement}]"
      end
    end

    class Oct
      def call(value)
        value.oct
      end

      def inspect
        "[oct]"
      end
    end

    class Backspace
      def call(value)
        value.bksp
      end

      def inspect
        "[bksp]"
      end
    end

    def self.part_one(input)
      buttons = input.lines.first.strip.split(" ")

      operations = buttons.map do |button|
        key = button.delete("[").delete("]")

        case key
        when /\A(\d)\z/
          Append.new($1)
        when /\A\*(\d)\z/
          Multiply.new($1)
        when /\A\/(\d)\z/
          Divide.new($1)
        when /\A(\d)->(\d)\z/
          arg_match = $~

          args = arg_match.to_a.last(2)

          if args.compact.length != 2
            raise "expected two args from #{arg_match}"
          end

          Replacement.new(*args)
        when "oct"
          Oct.new
        when "bksp"
          Backspace.new
        else
          raise "Could not parse #{button}/#{key}"
        end
      end

      all_sequences = (0..3).flat_map do |permutations|
        operations.repeated_permutation(permutations).to_a
      end

      all_sequences
        .map do |sequence|
          value = DisplayedValue.new

          sequence.each do |operation|
            operation.call(value)
          end

          value.to_i
        end
        .uniq
        .sum
    end

    class DisplayedValue
      def initialize
        @string = "0"
      end

      def to_i(*args)
        @string.to_i(*args)
      end

      def append(n)
        if @string == "0"
          @string = n.to_s.dup
        else
          @string << n.to_s
        end

        self
      end

      def *(n)
        parsed = Integer(@string)

        @string = (parsed * n.to_i).to_s

        self
      end

      def /(n)
        parsed = Integer(@string)

        @string = (parsed / n.to_i).to_s

        self
      rescue => e
        debugger
      end

      def gsub!(a, b)
        @string.gsub!(a.to_s, b.to_s)

        self
      end

      def oct
        parsed = Integer(@string)

        @string = parsed.to_s(8)

        self
      end

      def bksp
        if @string == "0"
          return self
        end

        @string = @string[0..-2]

        if @string.empty?
          @string = "0"
        end

        self
      end
    end
  end
end

if $0 == __FILE__
  puts(Five::Main.part_one(File.read(ARGV[0])))
end
