class Board

  def initialize
    board = [" ", " ", " ", " ", " ", " ", " ", " ", " "]
    win_patterns = [
    [0,1,2], [3,4,5], [6,7,8],
    [0,3,6], [1,4,7], [2,5,8], 
    [0,4,8], [2,4,6] 
    ]
    @board = board
    @win_patterns = win_patterns
  end

  def display_board
  puts "#{@board[0]} | #{@board[1]} | #{@board[2]}"
  puts "-- -- --"
  puts "#{@board[3]} | #{@board[4]} | #{@board[5]}"
  puts "-- -- --"
  puts "#{@board[6]} | #{@board[7]} | #{@board[8]}"
  end

  def win_check?(player)
    @win_patterns.any? do |pattern|
      pattern.all? {|i| @board[i] == player}
    end
  end

  def draw_check?
    @board.none? {|i| i == " " }
  end

  def empty_check?(index)
    @board[index] == " "
  end

  def update_board(index, player)
    @board[index] = player
  end
end