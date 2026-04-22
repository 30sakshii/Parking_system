json.array! @locations do |l|
    json.extract! l, :id, :location_name
end