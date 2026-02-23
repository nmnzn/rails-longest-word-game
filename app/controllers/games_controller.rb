class GamesController < ApplicationController
  require "open-uri"
  require "json"
  def new
    @grids = (0...10).map { (65 + rand(26)).chr }
  end

  def score
    @word = params[:input].downcase
    @letters = params[:grids].split.map(&:downcase)

    url = "https://dictionary.lewagon.com/#{@word}"
    data = JSON.parse(URI.open(url).read)

    @found = data["found"]
    @score = compute_score(@word, @letters)

    if !@found
      @message = "Sorry, #{@word.upcase} is not a valid English word."
      @score = 0
    elsif @score != @word.length
      @message = "#{@word.upcase} can't be built from the grid."
      @score = 0
    else
      @message = "Congratulations! #{@word.upcase} scored #{@score} points!"
    end
  end

  private

  def compute_score(word, letters)
    score = 0

    word.chars.uniq.each do |char|
      needed = word.count(char)
      available = letters.count(char)
      score += [needed, available].min
    end

    score
  end
end
