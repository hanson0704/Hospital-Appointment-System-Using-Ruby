class AppointmentsController < ApplicationController
  before_action :set_appointment, only: [:show, :edit, :update, :destroy, :confirm, :cancel, :complete]
  before_action :ensure_patient_or_admin!, only: [:new, :create]

  def index
    @appointments = if current_user.admin?
      Appointment.all
    elsif current_user.doctor?
      current_doctor.appointments
    else
      current_patient.appointments
    end

    @appointments = @appointments.includes(:doctor, :patient)
                                 .order(appointment_date: :asc)
                                 .page(params[:page]).per(10)
  end

  def show; end

  def new
    @appointment = Appointment.new
    @doctors     = Doctor.available.includes(:user)
  end

  def create
    @appointment = Appointment.new(appointment_params)
    @appointment.patient = current_patient

    if @appointment.save
      redirect_to @appointment, notice: "Appointment booked! Token: #{@appointment.token}"
    else
      @doctors = Doctor.available.includes(:user)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @doctors = Doctor.available.includes(:user)
  end

  def update
    if @appointment.update(appointment_params)
      redirect_to @appointment, notice: "Appointment updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @appointment.destroy
    redirect_to appointments_path, notice: "Appointment deleted."
  end

  def confirm
    @appointment.confirmed!
    redirect_to @appointment, notice: "Appointment confirmed."
  end

  def cancel
    @appointment.cancelled!
    redirect_to @appointment, notice: "Appointment cancelled."
  end

  def complete
    @appointment.completed!
    redirect_to @appointment, notice: "Appointment marked as completed."
  end

  def my_appointments
    @appointments = current_patient.appointments
                                  .upcoming
                                  .includes(:doctor)
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(:doctor_id, :appointment_date, :reason, :notes)
  end

  def ensure_patient_or_admin!
    unless current_user.patient? || current_user.admin?
      redirect_to root_path, alert: "Only patients can book appointments."
    end
  end
end
