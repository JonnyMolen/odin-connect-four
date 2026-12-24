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
      @board[5][column] = marker
    end

    def square(row, column)
      @board[5][column]
    end
end