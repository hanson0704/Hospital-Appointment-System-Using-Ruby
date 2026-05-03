class PatientsController < ApplicationController
  before_action :set_patient, only: [:show, :edit, :update]
  before_action :authorize_patient!, only: [:edit, :update]

  def index
    authorize! :index, Patient
    @patients = Patient.includes(:user).page(params[:page]).per(20)
  end

  def show
    @appointments = @patient.appointments.includes(:doctor).order(appointment_date: :desc)
  end

  def edit; end

  def update
    if @patient.update(patient_params)
      redirect_to @patient, notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_patient
    @patient = Patient.find(params[:id])
  end

  def patient_params
    params.require(:patient).permit(:date_of_birth, :gender, :blood_group,
                                    :medical_history, :allergies,
                                    :emergency_contact_name, :emergency_contact_phone)
  end

  def authorize_patient!
    unless current_user.admin? || @patient.user == current_user
      redirect_to root_path, alert: "Not authorized."
    end
  end
end
