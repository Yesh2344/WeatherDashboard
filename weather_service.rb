# Minor edit
# Minor edit
require 'httparty'
require 'json'

class WeatherService
  def self.get_weather_data(city, api_key)
    url = "http://api.openweathermap.org/data/2.5/weather"
    params = {
      q: city,
      units: 'metric',
      appid: api_key
    }
    response = HTTParty.get(url, query: params)
    JSON.parse(response.body, symbolize_names: true)
  rescue HTTParty::Error => e
    { error: e.message }
  end
end