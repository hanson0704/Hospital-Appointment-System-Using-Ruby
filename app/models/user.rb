class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { patient: 0, doctor: 1, admin: 2 }

  has_one :doctor_profile, class_name: "Doctor", dependent: :destroy
  has_one :patient_profile, class_name: "Patient", dependent: :destroy

  validates :name, presence: true

  after_create :create_profile

  def full_name
    name
  end

  def admin?
    role == "admin"
  end

  private

  def create_profile
    if patient?
      Patient.create!(user: self)
    elsif doctor?
      Doctor.create!(user: self, specialization: "General")
    end
  end
end
