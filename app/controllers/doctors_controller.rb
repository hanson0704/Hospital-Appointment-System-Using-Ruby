class DoctorsController < ApplicationController
  def index
    @doctors = Doctor.available.includes(:user)
    @doctors = @doctors.by_specialization(params[:specialization]) if params[:specialization].present?
    @specializations = Doctor.pluck(:specialization).uniq.sort
    @doctors = @doctors.page(params[:page]).per(12)
  end

  def show
    @doctor  = Doctor.find(params[:id])
    @slots   = @doctor.available_slots(params[:date] || Date.tomorrow)
  end
end
