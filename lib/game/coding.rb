# Game subclass for cpu guessing human generated code
class Coding < Game
  def initialize
    @found = Array.new(6) { 0 }
    @guess = []
    super
  end

  def play_game
    @code = human_code
    find_each
    win if @winner
    lose unless @winner
  end

  def find_each
    while turn < 5 || @found.sum < 4
      guess = make_guess
      result = compare(guess)
      @found[turn] = result.count(0) + result.count(1) - @found.sum
      print_result(result)
      @turn += 1
    end
    @found[5] = 4 - @found.sum
  end

  def make_guess
    guess = []
    @found.each_with_index do |num, index|
      num.times guess.push(@colors[index])
    end
    guess.push(@colors[@turn]) until guess.length >= 4
  end

  def human_code
    loop do
      puts 'Please enter a 4 color code (possible colors: red, blue, green, yellow, pink, white)'
      @code = gets.chomp.downcase.split
      break if @code.length == 4 && @code.all? { |color| @colors.include?(color) }

      puts 'Sorry, I didn\'t quite get that.'
    end
  end
end
