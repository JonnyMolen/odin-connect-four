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

    #display board
    def display
      @board.each do |row|
        puts row.join(" | ")
      end
      puts (1..7).to_a.join("   ")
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


# Player class
class Player
  attr_reader :name, :marker

  def initialize(name, marker)
      @name = name
      @marker = marker
  end
end

#Game Class
class Game
  attr_reader :current_player, :board

  #initialize
  def initialize
    @board = Board.new
    @player1 = Player.new("Player 1", "x")
    @player2 = Player.new("Player 2", "o")
    @current_player = @player1
  end

  #switch player
  def switch_player
    if @current_player == @player1
      @current_player = @player2
    else
      @current_player = @player1
    end
  end

  #valid move
  def valid_move?(column)
    column.between?(1, 7) && !@board.column_full?(column - 1)
  end

  #get player move
  def get_move
    puts "#{@current_player.name} (#{@current_player.marker}) enter column 1-7: "
    gets.to_i 
  end

  #play
  def play
    loop do
      #display board
      @board.display
      #get move
      move = get_move
      #if move invalid, print exception error
      unless valid_move?(move)
        puts "Please enter an open column 1-7: "
        next
      end
      #place marker and subtract by one
      @board.drop_piece(move - 1, @current_player.marker)

      #end game (win)
      if @board.win?(@current_player.marker)
        @board.display
        puts "#{@current_player.name} has won! Game Over!"
        break
      end
      
      #end game (tie)
      if @board.full?
        @board.display
        puts "Tie! No Winner."
        break
      end

      switch_player
      end
  end
end