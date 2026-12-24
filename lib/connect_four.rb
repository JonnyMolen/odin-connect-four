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


    def row_win?(marker)
    @board.any? do |row|
    row.each_cons(4).any? do |four|
      four.all? { |square| square == marker }
        end
      end
    end


    def column_win?(marker)
    @board.transpose.any? do |row|
    row.each_cons(4).any? do |four|
      four.all? { |square| square == marker }
        end
      end
    end


    def diagonal_win?(marker)
      [3, 4, 5].any? do |row|
        [0, 1, 2, 3].any? do |column|
          four = [
            @board[row][column],
            @board[row - 1][column + 1],
            @board[row - 2][column + 2],
            @board[row - 3][column + 3]
          ]
          four.all? { |square| square == marker }
        end
      end
    end

    def diagonal_win_down?(marker)
      [0, 1, 2].any? do |row|
        [0, 1, 2, 3].any? do |column|
          four = [
            @board[row][column],
            @board[row + 1][column + 1],
            @board[row + 2][column + 2],
            @board[row + 3][column + 3]
          ]
          four.all? { |square| square == marker }
        end
      end
    end

    #tie check
    def full?
        @board.flatten.all? { |square| square != " "}
    end

    def win?(marker)
      row_win?(marker) || column_win?(marker) || diagonal_win?(marker) || diagonal_win_down?(marker)
    end
end