class Booking < ApplicationRecord
  belongs_to :parking
  belongs_to :user

  enum :status, { pending: 0, booked: 1, cancelled: 2}

  validates :start_date, presence: true, comparison: { greater_than: Date.today, message: " must be grater than todays date"}
  validates :end_date, presence: true, comparison: { greater_than: :start_date, message: "must be grater than start date"}

  validate :vehicle_active_booking

  validate :check_parking
  validate :check_date
  validate :booking_within_7_days
  validate :check_capacity
  validate :vehicle_active_booking
  validate :check_user_valid

  def check_parking
    if parking.inactive? 
      errors.add(:base, "Parking is inactive, you can't create a booking")
    end
  end

  def check_date
    if start_date.nil? || end_date.nil?
      errors.add(:base, "Invalid date")
    end
  end

  def booking_within_7_days
    if start_date > Date.today + 7.days
      errors.add(:start_date, "Booking allowed only within in next 7 days ")
    end
  end

  def vehicle_active_booking

    existing = Booking.includes(:user).where(users: {vehicle_no: user.vehicle_no}).where(status: [:pending, :booked]).where("end_date >= ?", Date.today)
    if existing.exists?
      errors.add(:base, "vehicle already has active bookings")
    end
  end

  def check_capacity
    if parking.booked_count >= parking.capacity
      errors.add(:base, "Parking is full")
    end
  end

  def check_user_valid
    if user.inactive?
      errors.add(:base, "User is inactive")
    end
  end

  def total_price
    days = (end_date - start_date).to_i + 1
    price = parking.price_per_day * days

    if days >= 365
      price = price * 0.7
    elsif days >= 90
      price = price * 0.8
    elsif days >= 30
        price = price * 0.85
    elsif days >= 7
      price = price * 0.9
    end
    
    price.to_i

  end



end
