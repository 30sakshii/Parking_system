json.array! @locations do |loc|
    # json.extract! loc, :id, :city_name, :location_name
    json.partial! 'sakshi', city_location: loc 

end