require 'minitest/autorun'
require_relative '../weather_service'

class WeatherServiceTest < Minitest::Test
  def test_get_weather_data
    city = 'London'
    api_key = 'your_api_key'
    weather_data = WeatherService.get_weather_data(city, api_key)
    assert_equal Hash, weather_data.class
  end

  def test_get_weather_data_with_invalid_api_key
    city = 'London'
    api_key = 'invalid_api_key'
    weather_data = WeatherService.get_weather_data(city, api_key)
    assert_equal Hash, weather_data.class
    assert_equal 'Invalid API key', weather_data[:error]
  end
end