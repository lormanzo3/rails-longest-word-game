require "open-uri"

class GamesController < ApplicationController

  def new
    alphabet = ("A".."Z").to_a
    @letters = alphabet.sample(10)
  end

  def score
    @letters = params[:letters].split
    @answer = params[:word]
    @url = "https://dictionary.lewagon.com/#{@answer}"
    @parsed = JSON.parse(URI.parse(@url).read)
    if @answer.chars.all? { |char| @letters.count(char) >= @answer.count(char) } && @parsed["found"] == true
      @response = "Congratulations! #{@answer} is a valid English word!"
    elsif @answer.chars.all? { |char| @letters.count(char) < @answer.count(char) } && @parsed["found"] == true
      @response = "Sorry but #{@answer} can't be built out of #{@letters}"
    else
      @response = "Sorry but #{@answer} does not seem to be a valid English word..."
    end
  end
end
