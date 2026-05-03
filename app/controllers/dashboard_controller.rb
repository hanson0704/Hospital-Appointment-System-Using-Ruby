class DashboardController < ApplicationController
  def index
    if current_user.admin?
      @total_appointments = Appointment.count
      @pending_appointments = Appointment.pending.count
      @total_doctors  = Doctor.count
      @total_patients = Patient.count
      @todays_appointments = Appointment.for_today.includes(:doctor, :patient)
    elsif current_user.doctor?
      @doctor = current_doctor
      @upcoming = @doctor.appointments.upcoming.includes(:patient).limit(10)
      @todays   = @doctor.appointments.for_today.includes(:patient)
    else
      @patient  = current_patient
      @upcoming = @patient.appointments.upcoming.includes(:doctor).limit(5)
      @past     = @patient.appointments.past.includes(:doctor).limit(5)
    end
  end
end
