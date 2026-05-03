class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  rescue_from CanCan::AccessDenied do |exception|
    redirect_to root_path, alert: "Access Denied: #{exception.message}"
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up,   keys: [:name, :role, :phone])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone])
  end

  def current_patient
    @current_patient ||= current_user.patient_profile if current_user.patient?
  end

  def current_doctor
    @current_doctor ||= current_user.doctor_profile if current_user.doctor?
  end

  helper_method :current_patient, :current_doctor
end
