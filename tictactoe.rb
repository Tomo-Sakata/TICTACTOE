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

class Player
  attr_reader :symbol

  def initialize(symbol)
    @symbol = symbol
  end

end

class Game

  def initialize(board, player_first, player_second)
    @board = board
    @player_first = player_first
    @player_second = player_second
    @current_player = @player_first
  end

  def play_game
    puts "#{@current_player.symbol} Enter the number 1-9"
    input = gets.chomp.tr("０-９", "0-9")
    unless input.match?(/^[1-9]$/)
      puts "Please enter a number between 1 and 9"
      return :continue
    end
    input_value = input.to_i - 1
    if @board.empty_check?(input_value)
      @board.update_board(input_value, @current_player.symbol)
      @board.display_board
      if @board.win_check?(@current_player.symbol)
        puts "#{@current_player.symbol} is winner!!"
        return :end
      elsif @board.draw_check?
        puts "draw!!"
        return :end
      end
    @current_player = (@current_player == @player_first) ? @player_second : @player_first
    else
      puts "The symbol has already been entered. Try again"
      @board.display_board
      return :continue
    end
  end
end

game_instance = Game.new(board_instance, Player.new("◯"), Player.new("×"))
loop do
  break if game_instance.play_game == :end
end