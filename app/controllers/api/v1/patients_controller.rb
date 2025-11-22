module Api
  module V1
    class PatientsController < ApplicationController
      def index
        patients = if params[:search].present?
                     Patient.where("name LIKE ? OR phone LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
                   else
                     Patient.all
                   end
        render json: patients
      end
    end
  end
end
