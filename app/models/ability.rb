class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new

    if user.admin?
      can :manage, :all

    elsif user.doctor?
      doctor = user.doctor_profile
      can :read,   Appointment, doctor_id: doctor.id
      can :update, Appointment, doctor_id: doctor.id
      can [:confirm, :complete, :cancel], Appointment, doctor_id: doctor.id
      can :read, Patient
      can :read, Doctor
      can :update, Doctor, user_id: user.id

    elsif user.patient?
      patient = user.patient_profile
      can :create, Appointment
      can :read,   Appointment, patient_id: patient.id
      can :cancel, Appointment, patient_id: patient.id, status: "pending"
      can :update, Patient, user_id: user.id
      can :read,   Doctor
    end
  end
end
