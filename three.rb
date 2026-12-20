module Three
  class Main
    def initialize(trees, grid_size)
      @trees = trees
      @grid_size = grid_size
    end

    def count_simple_squares
      @trees.sum do |tree|
        row, col = tree

        row_partners = @trees.select do |other_row, other_col|
          other_row == row && other_col > col
        end

        row_partners.count do |row_partner|
          simple_square_exists?(tree, row_partner)
        end
      end
    end

    def simple_square_exists?(tree, other_tree)
      row, col = tree
      other_row, other_col = other_tree

      col_distance = other_col - col

      if col_distance <= 0
        raise "square_exists? called with other_tree the same or earlier column than tree"
      end

      left_bottom_corner = [row + col_distance, col]
      right_bottom_corner = [row + col_distance, other_col]

      @trees.include?(left_bottom_corner) && @trees.include?(right_bottom_corner)
    end

    def count_squares
      tree_set = @trees.to_set
      squares = Set.new
      sides = @trees.combination(2)

      sides.each do |side|
        normalized_side = side.sort

        origin, destination = normalized_side

        complements = [rotate_90_clockwise(side), rotate_90_counter_clockwise(side)]

        if complements.all? { |tree| trees.include?(tree) }
          normalized_square = (normalized_side + complements).sort

          squares << normalized_square
        end
      end

      squares.length
    end

    def rotate_90_clockwise(side)
      origin, destination = side

      row_difference = destination[0] - origin[0]
      col_difference = destination[1] - origin[1]

      [origin[0] + col_difference, origin[1] - row_difference]
    end

    def rotate_90_counter_clockwise(side)
      origin, destination = side

      row_difference = destination[0] - origin[0]
      col_difference = destination[1] - origin[1]

      [destination[0] + col_difference, destination[1] - row_difference]
    end

    def debug_points(points)
      (0..@grid_size)
        .map do |row|
          (0..@grid_size)
            .map do |col|
              points.include?([row, col]) ? "#" : "."
            end
            .join(" ")
        end
        .join("\n")
    end

    def distance(origin, destination)
      origin_row, origin_col = origin
      destination_row, destination_col = destination

      (destination_row - origin_row).abs + (destination_col - origin_col).abs
    end

    def parallel?(side_a, side_b)
      orientation(side_a) == orientation(side_b)
    end

    def orientation(side)
      origin, destination = side

      destination.map.with_index { |coordinate, index| coordinate - origin[index] }
    end

    def self.from_input(input)
      trees = input.lines.map(&:strip).flat_map.with_index do |line, row|
        line.chars.filter_map.with_index do |char, col|
          if char == "#"
            [row, col]
          end
        end
      end

      grid_size = input.lines.length - 1

      new(trees, grid_size)
    end
  end
end

if $0 == __FILE__
  puts(Three::Main.from_input(File.read(ARGV[0])).count_simple_squares)
  puts(Three::Main.from_input(File.read(ARGV[0])).count_squares)
end
