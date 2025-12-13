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