module Api
  module V1
    class AppointmentsController < ApplicationController
      def index
        appointments = Appointment.all.order(start_time: :desc)
        render json: appointments, each_serializer: AppointmentSerializer
      end

      def create
        appointment = Appointment.new(appointment_params)

        if appointment.save
          render json: appointment, status: :created, serializer: AppointmentSerializer
        else
          render json: { errors: appointment.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def available
        doctor = Doctor.find(params[:doctor_id])
        date = params[:date].to_date
        
        work_start = date.to_time.change(hour: 9)
        work_end = date.to_time.change(hour: 17)
        
        booked_slots = doctor.appointments.where(start_time: date.all_day).pluck(:start_time, :end_time)
        
        available_slots = []
        current_slot = work_start

        while current_slot < work_end
          slot_end = current_slot + 1.hour
          
          is_booked = booked_slots.any? do |start, finish|
            (current_slot >= start && current_slot < finish) || (slot_end > start && slot_end <= finish)
          end

          unless is_booked
            available_slots << { start_time: current_slot, end_time: slot_end }
          end

          current_slot += 1.hour
        end

        render json: available_slots
      end

      private

      def appointment_params
        params.require(:appointment).permit(:doctor_id, :patient_id, :start_time, :end_time, :reason)
      end
    end
  end
end
