class Estimate < ApplicationRecord
  belongs_to :event
  belongs_to :estimate_type
  belongs_to :user
end
