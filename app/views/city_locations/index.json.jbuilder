json.array! @cities do |loc|
    json.extract! loc,  :city_name

    # json.partial! 'sakshi', city_location: loc 

    # sakshi = partial file name

end