class Event < ApplicationRecord
  
  IDENTITY_RELATIONSHIP = :all # could also be :all
  IDENTITY_COLUMNS = [:name, :date_start, :city, :state]
  include FindOrCreate
  
end
