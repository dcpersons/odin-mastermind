require_relative 'lib/game'
require_relative 'lib/game/guessing'
require_relative 'lib/game/coding'
require 'colorize'

Game.new_game
loop do
  puts 'Would you like to play again? (y/n)'
  response = gets.chomp.downcase
  Game.new_game if response == 'y'
  break if response == 'n'

  puts 'Sorry, I didn\'t quite get that.' unless response == 'y'
end
