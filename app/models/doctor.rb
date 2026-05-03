class Doctor < ApplicationRecord
  belongs_to :user
  has_many   :appointments, dependent: :destroy
  has_many   :patients, through: :appointments

  validates :specialization, presence: true
  validates :experience_years, numericality: { greater_than_or_equal_to: 0 }

  scope :available, -> { where(available: true) }
  scope :by_specialization, ->(spec) { where(specialization: spec) }

  def full_name
    user.name
  end

  def email
    user.email
  end

  def booked_on?(datetime)
    appointments.confirmed
                .where(appointment_date: datetime...(datetime + 30.minutes))
                .exists?
  end

  def available_slots(date)
    start_time = Time.parse("#{date} #{available_from || '09:00'}")
    end_time   = Time.parse("#{date} #{available_to   || '17:00'}")
    slots      = []

    current = start_time
    while current < end_time
      slots << current unless booked_on?(current)
      current += 30.minutes
    end

    slots
  end
end
