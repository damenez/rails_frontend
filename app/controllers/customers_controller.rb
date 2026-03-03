# class CustomersController < ApplicationController
#   def index
#   end

#   def show
#   end
# end

require 'net/http'
require 'uri'
require 'json'

class CustomersController < ApplicationController
  def index
  end

  def show
    customer_id = params[:id]
    url = URI("http://localhost:5000/api/customers/#{customer_id}")
    res = Net::HTTP.get_response(url)
    if res.is_a?(Net::HTTPSuccess)
      @customer = JSON.parse(res.body)
    else
      @error = "Customer not found or API error"
    end
  end
end

