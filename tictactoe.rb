board = [" ", " ", " ", " ", " ", " ", " ", " ", " "]

def display_board(board)
  puts "#{board[0]} | #{board[1]} | #{board[2]}"
  puts "-- -- --"
  puts "#{board[3]} | #{board[4]} | #{board[5]}"
  puts "-- -- --"
  puts "#{board[6]} | #{board[7]} | #{board[8]}"
end

display_board(board)

player = "◯"

loop do
  puts "[first] Enter the number 1-9"
  input_value = gets.chomp.tr("０-９", "0-9").to_i - 1
  if board[input_value] == " "
    board[input_value] = player
    if player == "◯"
      player = "×"
    else
      player = "◯"
    end
  else
    puts "The symbol has already been entered"
    break
  end
  display_board(board)
end