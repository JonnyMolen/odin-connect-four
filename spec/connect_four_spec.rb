require_relative "../lib/connect_four"

describe Board do
  #6 rows test
  it "has 6 rows" do
    # make a new board
    board = Board.new     
    expect(board.rows).to eq(6) # how many rows? / what should it be?
  end

  #7 columns test
  it "has 7 columns" do
    #make a new board
    board = Board.new
    expect(board.columns).to eq(7)
  end

  #gravity test
  it "drops a piece at the bottom of an empty column" do
  board = Board.new
  board.drop_piece(1,"x")
  expect(board.square(5, 1)).to eq("x")
  end

  #stacking test
  it "drops a piece on top of another piece" do
    board = Board.new
    board.drop_piece(1,"x")
    board.drop_piece(1, "o")
    expect(board.square(4,1)).to eq("o")
  end

  #empty test
  it "says column is empty" do
    board = Board.new
    expect(board.column_full?(1)).to eq(false)
  end

  #full test
  it "says column is full" do
  board = Board.new
  6.times{board.drop_piece(1, "x")}
  expect(board.column_full?(1)).to eq(true)
  end

  #horizontal win
  it "says 4 in a row sideways is a win" do
  board = Board.new
  # drop an "x" in 4 columns that are side by side
  4.times{ |column| board.drop_piece(column,"x")}
  expect(board.win?("x")).to eq(true)
  end
  
  #vertical win
  it "says 4 in a row on top of each other is a win" do
  board = Board.new
  # drop an "x" in 4 columns that are on top of each other
  4.times{ board.drop_piece(1,"x")}
  expect(board.win?("x")).to eq(true)
  end

  #diagonal win (going up)
  it "says 4 in a row diagonally going up is a win" do
    board = Board.new

    # column 0
    board.drop_piece(0, "x")
    # column 1
    board.drop_piece(1, "o")
    board.drop_piece(1, "x")
    # column 2
    2.times { board.drop_piece(2, "o") }
    board.drop_piece(2, "x")
    # column 3
    3.times { board.drop_piece(3, "o") }
    board.drop_piece(3, "x")

    expect(board.win?("x")).to eq(true)
  end

  #diagonal win (going down to the right)
  it "says 4 in a row diagonally down is a win" do
    board = Board.new

    3.times { board.drop_piece(0, "o") }
    board.drop_piece(0, "x")

    2.times { board.drop_piece(1, "o") }
    board.drop_piece(1, "x")
    board.drop_piece(2, "o")
    board.drop_piece(2, "x")
    board.drop_piece(3, "x")

    expect(board.win?("x")).to eq(true)
  end

  #no win (3 in a row)
  it "says 3 in a row sideways is not a win" do
  board = Board.new
  # drop an "x" in 3 columns that are side by side
  3.times{ |column| board.drop_piece(column,"x")}
  expect(board.win?("x")).to eq(false)
  end

  #no win (gap)
  it "says 4 with a gap is not a win" do
  board = Board.new
  # drop an "x" in 4 columns that are side by side
  3.times{ |column| board.drop_piece(column,"x")}
  board.drop_piece(4, "x")
  expect(board.win?("x")).to eq(false)
  end

  #tie
  it "says a board is not full" do
  board = Board.new
  expect(board.full?).to eq(false)
  end

  it "says a board with every square filled is full" do
    board = Board.new
    7.times do |column|
      6.times { board.drop_piece(column, "x") }
    end
  end
end

describe Game do
  it "starts with player 1" do
    game = Game.new
    expect(game.current_player.name).to eq("Player 1")
  end

  it "switches to player 2" do
    game = Game.new
    game.switch_player                
    expect(game.current_player.name).to eq("Player 2")
  end

  it "accepts a column from 1 to 7" do
    game = Game.new
    expect(game.valid_move?(3)).to eq(true)
  end

  it "rejects a column that is not on the board" do
    game = Game.new
    expect(game.valid_move?(8)).to eq(false)
  end

  it "rejects a column that is full" do
    game = Game.new
    6.times { game.board.drop_piece(0, "x") }
    expect(game.valid_move?(1)).to eq(false)
  end

  it "turns what the player types into a number" do
    game = Game.new
    allow(game).to receive(:puts)                     
    allow(game).to receive(:gets).and_return("3\n")     
    expect(game.get_move).to eq(3)
  end

  it "announces the winner" do
    game = Game.new
    allow(game).to receive(:gets).and_return("1\n", "2\n", "1\n", "2\n", "1\n", "2\n", "1\n")
    expect { game.play }.to output(/Player 1 has won/).to_stdout
  end

  
end

