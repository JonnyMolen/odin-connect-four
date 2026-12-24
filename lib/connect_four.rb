#Build a connect four game with TDD

# Board Class
class Board
      #initialize board
    def initialize
      #creates board
      @board = Array.new(6) {
        Array.new(7, " ") 
        }
    end

    def rows
      @board.length
    end

    def columns
      @board[1].length
    end

    def drop_piece(column, marker)
      row = [5, 4, 3, 2, 1, 0].find { |r| @board[r][column] == " "}
      @board[row][column] = marker
    end

    def square(row, column)
      @board[row][column]
    end

    def column_full?(column)
      @board[0][column] != " "
    end
end