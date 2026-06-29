# Game subclass for human guessing a CPU code.
class Guessing < Game
  def play_game
    @code = cpu_code
    guesses
    if @winner
      win
    else
      lose
    end
  end

  def guesses
    12.times do
      guess = fetch_guess
      result = compare(guess)
      print_result(result)
      @turn += 1
      break if @winner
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

  def cpu_code
    code = Array.new(4) { (rand * 6).to_i }
    colors = %w[red blue green yellow pink white]
    code.map do |n|
      colors[n]
    end
  end

  def win
    puts "Congratulations, you got the code in #{@turn + 1} guesses!"
  end

  def lose
    puts 'You failed to guess the code in 12 tries. The code was:'
    put_guess(@code)
  end
end
