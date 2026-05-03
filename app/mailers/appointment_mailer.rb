class AppointmentMailer < ApplicationMailer
  default from: "noreply@hospitalapp.com"

  def confirmation(appointment)
    @appointment = appointment
    @patient     = appointment.patient
    @doctor      = appointment.doctor

    mail(
      to:      @patient.email,
      subject: "Appointment Confirmed — Token: #{@appointment.token}"
    )
  end

  def cancellation(appointment)
    @appointment = appointment
    @patient     = appointment.patient
    @doctor      = appointment.doctor

    mail(
      to:      @patient.email,
      subject: "Your Appointment Has Been Cancelled"
    )
  end
end