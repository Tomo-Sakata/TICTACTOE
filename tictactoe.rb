board = [" ", " ", " ", " ", " ", " ", " ", " ", " "]

def display_board(board)
  puts "#{board[0]} | #{board[1]} | #{board[2]}"
  puts "-- -- --"
  puts "#{board[3]} | #{board[4]} | #{board[5]}"
  puts "-- -- --"
  puts "#{board[6]} | #{board[7]} | #{board[8]}"
end

display_board(board)

win_patterns = [
[0,1,2], [3,4,5], [6,7,8],
[0,3,6], [1,4,7], [2,5,8], 
[0,4,8], [2,4,6] ]

player = "◯"

def win_check?(win_patterns, board, player)
  win_patterns.any? do |pattern|
    pattern.all? {|i| board[i] == player}
  end
end

def draw_check?(board)
  board.none? {|i| i == " " }
end

loop do
  puts "[first] Enter the number 1-9"
  input = gets.chomp.tr("０-９", "0-9")
  unless input.match?(/^[1-9]$/)
    puts "Please enter a number between 1 and 9"
    next
  end
  input_value = input.to_i - 1

  if board[input_value] == " "
    board[input_value] = player
    display_board(board)
    if win_check?(win_patterns, board, player)
      puts "#{player} is winner!!"
      break
    elsif draw_check?(board)
      puts "draw!!"
      break
    end

    player = (player == "◯") ? "×" : "◯"
  else
    puts "The symbol has already been entered. Try again"
    display_board(board)
    next
  end
end