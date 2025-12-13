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

board_instance = Board.new
board_instance.display_board

player = "◯"

loop do
  puts "[first] Enter the number 1-9"
  input = gets.chomp.tr("０-９", "0-9")
  unless input.match?(/^[1-9]$/)
    puts "Please enter a number between 1 and 9"
    next
  end
  input_value = input.to_i - 1

  if board_instance.empty_check?(input_value)
    board_instance.update_board(input_value, player)
    board_instance.display_board
    if board_instance.win_check?(player)
      puts "#{player} is winner!!"
      break
    elsif board_instance.draw_check?
      puts "draw!!"
      break
    end
    player = (player == "◯") ? "×" : "◯"
  else
    puts "The symbol has already been entered. Try again"
    board_instance.display_board
    next
  end
end