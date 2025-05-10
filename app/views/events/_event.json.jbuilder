json.extract! event, :id, :name, :date_start, :date_end, :city, :state, :country, :created_at, :updated_at
json.url event_url(event, format: :json)
