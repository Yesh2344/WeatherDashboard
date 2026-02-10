require 'dotenv/load'

class Configuration
  def self.city
    ENV['CITY']
  end

  def self.api_key
    ENV['API_KEY']
  end
end