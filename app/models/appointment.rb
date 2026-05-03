class Appointment < ApplicationRecord
  belongs_to :doctor
  belongs_to :patient

  enum :status, { pending: 0, confirmed: 1, cancelled: 2, completed: 3 }

  validates :appointment_date, presence: true
  validates :reason, presence: true
  validates :token, uniqueness: true
  validate  :appointment_date_must_be_future
  validate  :doctor_must_be_available
  validate  :no_double_booking

  before_validation :generate_token, on: :create
  after_create      :send_confirmation_email
  after_update      :send_cancellation_email, if: -> { saved_change_to_status? && cancelled? }

  scope :upcoming,  -> { where("appointment_date >= ?", Time.current).order(:appointment_date) }
  scope :past,      -> { where("appointment_date < ?",  Time.current).order(appointment_date: :desc) }
  scope :for_today, -> { where(appointment_date: Time.current.beginning_of_day..Time.current.end_of_day) }

  def formatted_date
    appointment_date.strftime("%B %d, %Y at %I:%M %p")
  end

  private

  def generate_token
    self.token = SecureRandom.hex(8).upcase
  end

  def appointment_date_must_be_future
    return unless appointment_date
    if appointment_date < Time.current
      errors.add(:appointment_date, "must be in the future")
    end
  end

  def doctor_must_be_available
    return unless doctor
    unless doctor.available?
      errors.add(:doctor, "is not currently available for appointments")
    end
  end

  def no_double_booking
    return unless doctor && appointment_date
    overlap = Appointment
      .confirmed
      .where(doctor: doctor)
      .where(appointment_date: appointment_date...(appointment_date + 30.minutes))
      .where.not(id: id)

    errors.add(:appointment_date, "slot is already booked") if overlap.exists?
  end

  def send_confirmation_email
    ::AppointmentMailer.confirmation(self).deliver_later
  end

  def send_cancellation_email
    ::AppointmentMailer.cancellation(self).deliver_later
  end
end
