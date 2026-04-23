class Parking < ApplicationRecord
  belongs_to :city_location
  has_many :bookings, dependent: :destroy

  enum :vehicle_type, { car: 0, bike: 1}

  enum :status, { active: 0, inactive: 1}

  before_validation :format_data

  validates :building_name, presence: true, format: { with: /\A[AB]\Z/, message: "allowed only A and B"}
  validates :floor_name, presence: true, format: { with: /\AP[1-4]\Z/, message: "allowed only P1,P2,P3,P4"}
  validates :vehicle_type, presence: true
  validates :city_location_id, presence: true

  validates :floor_name, uniqueness: { scope: [:building_name, :city_location_id]}

  validate :check_city
 

  def format_data
    self.building_name = building_name.strip.upcase
    self.floor_name = floor_name.strip.upcase
  end

  def check_city
    if city_location.status == "inactive"
      errors.add(:base, "city is inactive, you can't create parking")
    end
  end

  def price_per_day
    car? ? car_price_per_day : bike_price_per_day
  end

  def capacity
    car? ? 5:10
  end

  def active_bookings
    bookings.where(status: [:pending, :booked]).where("end_date >= ?", Date.today)
  end

  def booked_count
    active_bookings.count
  end

  def availability_status
    booked_count < capacity ? "available" : "full"
  end

  def available_form
    return Date.today if availability_status == "available"

    earliest_end = active_bookings.minimum(:end_date)
    earliest_end ? earliest_end + 1.day : Date.today
  end

end
