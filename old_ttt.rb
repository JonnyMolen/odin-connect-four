# Build a connect four game with TDD


# board class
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
    end

    #place marker method
    def place_marker(row, column, marker)
        @board[row][column] = marker
    end

    #square free?
    def square_free?(row, column)
        @board[row][column] == " "
    end

    #win check (vertical and horizontal)
    #row
    def row_win?(marker)
      @board.any? do |row|
        row.all? { |square| square == marker}
      end
    end
    #column
    def column_win?(marker)
      @board.transpose.any? do |column|
        column.all? { |square| square == marker}
      end
    end

    #win check (diagonal)
    def diagonal_win?(marker)
      diagonals = [@board[0][0], @board[1][1], @board[2][2]],
                  [@board[2][0], @board[1][1], @board[0][2]]
      #check
        diagonals.any? do |diagonal|
          diagonal.all? { |square| square == marker}
      end
    end

    #win check 
    def win?(marker)
        row_win?(marker) || column_win?(marker) || diagonal_win?(marker)
    end

    #tie check
    def full?
        @board.flatten.all? { |square| square != " "}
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

# Game class
class Game
  # attr_reader :current_player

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

  #get move
  def get_move
    puts "#{@current_player.name} (#{@current_player.marker}) enter row column (ex: 1 2): "
    gets.split.map { |number| number.to_i }
  end

  #valid move
  def valid_move?(move)
    (move.length == 2 && 
    move.all?{ |number| number.between?(1, 3)} &&
    (@board.square_free?(move[0]- 1, move[1] - 1)))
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
        puts "Please enter a valid row/column [1, 3]"
        next
      end
      #place marker and subtract by one
      @board.place_marker(move[0] - 1, move[1] - 1, @current_player.marker)      
      #switch players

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