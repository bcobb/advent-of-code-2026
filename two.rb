require 'debug'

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

    def self.part_two(input)
      distance_matrix = compute_distance_matrix
      distance = 0
      position = 'r'

      possibilities = input.chars.tally

      while possibilities.any?
        next_position = farthest_from(position, possibilities, distance_matrix)
        repeats = possibilities.delete(next_position)

        if position != next_position
          one_time_travel = distance_matrix.dig(position, next_position)
          repeats -= 1
        else
          one_time_travel = 0
        end

        repeated_travel = distance_matrix.dig(next_position, next_position) * repeats

        distance += one_time_travel
        distance += repeated_travel
        position = next_position
      end

      distance
    end

    def self.farthest_from(position, possibilities, distance_matrix)
      possibilities.keys.max_by do |other_position|
        distance_matrix.dig(position, other_position)
      end
    end
  end
end

if $0 == __FILE__
  puts Two::Main.part_one(File.read(ARGV[0]))
  puts Two::Main.part_two(File.read(ARGV[0]))
end
