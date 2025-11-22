module Api
  module V1
    class DoctorsController < ApplicationController
      def index
        doctors = Doctor.all
        render json: doctors
      end

      def schedule
        doctor = Doctor.find(params[:id])
        appointments = doctor.appointments.where(start_time: params[:date].to_date.all_day)
        render json: appointments, each_serializer: AppointmentSerializer
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Doctor not found' }, status: :not_found
      end
    end
  end
end
