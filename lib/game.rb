# Class for creating games of mastermind.
class Game
  def initialize
    @winner = false
    @turn = 0
    @code = nil
    @colors = %w[red blue green yellow pink white]
    play_game
  end

  def self.new_game
    loop do
      puts 'Would you like to guess a code or make a code? (Guess/code):'
      game_mode = gets.chomp.downcase
      Guessing.new if game_mode == 'guess'
      Coding.new if game_mode == 'code'
      break if %w[guess code].include?(game_mode)

      puts 'Sorry, I didn\'t quite get that.'
    end
  end

  def compare(guess)
    filtered = find_exact(guess)
    find_matches(filtered[0], filtered[1])
  end

  def find_exact(guess)
    exact_matches = [guess.clone, @code.clone]
    exact_matches[0].each_with_index do |guess_c, i|
      if guess_c == @code[i]
        exact_matches[1][i] = nil
        exact_matches[0][i] = 0
      end
    end
    exact_matches
  end

  def find_matches(filtered_guess, filtered_code)
    filtered_guess.each_with_index do |guess, i|
      if filtered_code.include?(guess)
        filtered_code[filtered_code.index(guess)] = nil
        filtered_guess[i] = 1
      elsif guess != 0
        filtered_guess[i] = 2
      end
    end
    filtered_guess
  end

  def put_result(result)
    color_code = ['O'.colorize(:green), 'O'.colorize(:yellow), 'O'.colorize(:red)]
    results = result.sort.map { |item| color_code[item] }
    puts 'Your results are:'
    puts results
  end

  def put_guess(guess)
    guess.each do |guess|
      case guess
      when 'red'
        puts 'red'.colorize(:red)
      when 'blue'
        puts 'blue'.colorize(:blue)
      when 'green'
        puts 'green'.colorize(:green)
      when 'yellow'
        puts 'yellow'.colorize(:yellow)
      when 'pink'
        puts 'pink'.colorize(:light_magenta)
      when 'white'
        puts 'white'.colorize(:white)
      end
    end
  end
end
