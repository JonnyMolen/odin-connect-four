require_relative "../lib/connect_four"

describe Board do
  it "has 6 rows" do
    # make a new board
    board = Board.new     
    expect(board.rows).to eq(6) # how many rows? / what should it be?
  end

  it "has 7 columns" do
    #make a new board
    board = Board.new
    expect(board.columns).to eq(7)
  end
  
end