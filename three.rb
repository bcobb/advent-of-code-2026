module Three
  class Main
    def initialize(trees)
      @trees = trees
    end

    def count_squares
      @trees.sum do |tree|
        row, col = tree

        row_partners = @trees.select do |other_row, other_col|
          other_row == row && other_col > col
        end

        row_partners.count do |row_partner|
          square_exists?(tree, row_partner)
        end
      end
    end

    def square_exists?(tree, other_tree)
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
  end

  def self.input_to_trees(input)
    input.lines.map(&:strip).flat_map.with_index do |line, row|
      line.chars.filter_map.with_index do |char, col|
        if char == "#"
          [row, col]
        end
      end
    end
  end
end

if $0 == __FILE__
  puts Three::Main.new(Three.input_to_trees(File.read(ARGV[0]))).count_squares
end
