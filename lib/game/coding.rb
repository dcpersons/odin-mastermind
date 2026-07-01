# Game subclass for cpu guessing human generated code
class Coding < Game
  def initialize
    @found = { 'red' => 0,
               'blue' => 0,
               'green' => 0,
               'yellow' => 0,
               'pink' => 0 }
    @answer = Array.new(4) { nil }
    @unused = nil
    super
  end

  def play_game
    human_code
    guesses
    puts "The computer found your code in #{@turn} guesses!" if @winner
    puts 'The computer failed to find your code! Good job!' unless @winner
  end

  def guesses
    find_each
    @unused = @found.key(0)
    find_place until @answer.compact.length == 4 || @turn >= 12
    make_guess(@answer) if @turn < 12
  end

  def find_place
    guess = @answer.map { |color| color.nil? ? @unused : color }
    guess.each_with_index do |item, index|
      color = @found.find { |_, value| value.positive? }[0]
      next unless item == @unused

      guess[index] = color
      next unless found_place?(guess, index)

      @answer[guess.rindex(color)] = color
      @found[color] -= 1
      break
    end
  end

  def found_place?(guess, index)
    index == [3, @answer.rindex(nil)].compact.min ||
      make_guess(guess) == @answer.compact.length + 1
  end

  def find_each
    @found.each do |key, _|
      break if @found.values.sum == 4

      @found[key] = make_guess(Array.new(4) { key })
    end
    @found['white'] = 4 - @found.values.sum
  end

  def make_guess(guess)
    put_guess(guess)
    result = compare(guess)
    put_result(result)
    @winner = true if result.all?(0)
    @turn += 1
    result.count(0)
  end

  def human_code
    loop do
      puts 'Please enter a 4 color code (possible colors: red, blue, green, yellow, pink, white)'
      @code = gets.chomp.downcase.split
      break if @code.length == 4 && @code.all? { |color| @colors.include?(color) }

      puts 'Sorry, I didn\'t quite get that.'
    end
  end

  def put_guess(guess)
    puts "Guess ##{@turn + 1}:"
    super
  end
end
