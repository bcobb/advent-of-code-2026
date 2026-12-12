module Two
  class Main
    def self.compute_distance_matrix
      colors = %w(r o y g b v)
      colors.to_h do |color|
        key = color

        inner_matrix = colors.to_h do |other_color|
          [other_color, other_color == color ? colors.length : ((colors.index(other_color) - colors.index(color)) % colors.length)]
        end

        [key, inner_matrix]
      end
    end

    def self.part_one(input)
      distance_matrix = compute_distance_matrix
      initial_state = {
        sum: 0,
        current: 'r'
      }

      final_state = input.chars.each_with_object(initial_state) do |char, wip_state|
        distance = distance_matrix.dig(wip_state[:current], char)
        wip_state[:sum] += distance
        wip_state[:current] = char
      end

      final_state.fetch(:sum)
    end
  end
end

if $0 == __FILE__
  puts Two::Main.part_one(File.read(ARGV[0]))
end
