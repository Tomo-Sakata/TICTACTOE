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

loop do
  puts "[first] Enter the number 1-9"
  input_value = gets.chomp.tr("０-９", "0-9").to_i - 1
  if board[input_value] == " "
    board[input_value] = player
    display_board(board)
    if win_patterns.any? do |pattern|
      pattern.all? {|i| board[i] == player}
      end
      puts "#{player} is winner!!"
      # display_board(board)
      break
    elsif board.none? {|i| i == " " }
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