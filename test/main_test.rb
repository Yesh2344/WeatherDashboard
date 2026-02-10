require 'minitest/autorun'
require_relative '../main'

class MainTest < Minitest::Test
  def test_get_root
    get '/'
    assert_equal 200, last_response.status
  end
end