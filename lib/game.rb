# Class for creating games of mastermind
class Game
  def initialize
    @winner = false
  end

  def self.new_game
    game = Game.new
    game.play_game
  end

  def play_game
    code = cpu_code
    turn = guesses(code)
    if @winner
      win(turn)
    else
      lose(code)
    end
  end

  def guesses(code)
    12.times do |turn|
      guess = fetch_guess
      result = compare(guess, code)
      print_result(result, turn)
      return turn if @winner
    end
  end

  def compare(guess, code)
    filtered = find_exact(guess, code)
    find_matches(filtered)
  end

  def find_exact(guess, code)
    exact_matches = [guess.clone, code.clone]
    exact_matches[0].each_with_index do |guess_c, i|
      if guess_c == code[i]
        exact_matches[1][i] = nil
        exact_matches[0][i] = 0
      end
    end
    exact_matches
  end

  def find_matches(filtered)
    filtered[0].each_with_index do |guess, i|
      if filtered[1].include?(guess)
        filtered[1][i] = nil
        filtered[0][i] = 1
      elsif guess != 0
        filtered[0][i] = 2
      end
    end
    filtered[0]
  end

  def print_result(result, turn)
    color_code = ['O'.colorize(:green), 'O'.colorize(:yellow), 'O'.colorize(:red)]
    results = result.sort.map do |item|
      color_code[item]
    end
    puts 'Your results are:'
    puts results
    puts 'Green means a color is in the right place, yellow means a color is '\
    'correct but in the wrong place, and red means a color is incorrect'
    if results.all?('O'.colorize(:green))
      @winner = true
    else
      puts "You have #{11 - turn} guesses left."
    end
  end

  def fetch_guess
    loop do
      puts 'Please guess 4 colors (possible colors: red, blue, green, yellow, pink, white)'
      guess = gets.chomp.downcase.split
      puts 'You guessed:'
      put_guess(guess)
      return guess if guess.length == 4

      puts 'Sorry, I didn\'t quite get that.'
    end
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

  def win(turn)
    puts "Congratulations, you got the code in #{turn + 1} guesses!"
  end

  def lose(code)
    puts "You failed to guess the code in 12 tries. The code was #{code}"
  end

  def cpu_code
    code = Array.new(4) { (rand * 6).to_i }
    colors = %w[red blue green yellow pink white]
    code.map do |n|
      colors[n]
    end
  end
end
