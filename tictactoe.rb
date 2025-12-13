require_relative "lib/board"
require_relative "lib/player"
require_relative "lib/game"

board_instance = Board.new
board_instance.display_board
game_instance = Game.new(board_instance, Player.new("◯"), Player.new("×"))

loop do
  break if game_instance.play_game == :end
end