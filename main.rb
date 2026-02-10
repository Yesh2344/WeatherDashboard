# Minor edit
require 'sinatra'
require 'httparty'
require 'json'
require 'dotenv/load'
require_relative 'weather_service'
require_relative 'configuration'

class WeatherDashboard < Sinatra::Base
  get '/' do
    weather_data = WeatherService.get_weather_data(ENV['CITY'], ENV['API_KEY'])
    erb :index, locals: { weather_data: weather_data }
  end
end