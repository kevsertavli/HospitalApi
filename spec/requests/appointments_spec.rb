require 'rails_helper'

RSpec.describe "Appointments", type: :request do
  let!(:doctor) { Doctor.create!(name: "Dr. Test", speciality: "General") }
  let!(:patient) { Patient.create!(name: "Test Patient", phone: "123", birthdate: "2000-01-01") }

  describe "POST /api/v1/appointments" do
    it "creates a new appointment" do
      post "/api/v1/appointments", params: {
        appointment: {
          doctor_id: doctor.id,
          patient_id: patient.id,
          start_time: Time.now,
          end_time: Time.now + 1.hour,
          reason: "Checkup"
        }
      }

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)['status']).to eq('scheduled')
    end

    it "returns error when overlapping" do
      start_time = Time.now
      end_time = start_time + 1.hour

      Appointment.create!(
        doctor: doctor,
        patient: patient,
        start_time: start_time,
        end_time: end_time,
        reason: "First"
      )

      post "/api/v1/appointments", params: {
        appointment: {
          doctor_id: doctor.id,
          patient_id: patient.id,
          start_time: start_time,
          end_time: end_time,
          reason: "Second"
        }
      }

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /api/v1/appointments/available" do
    it "returns available slots" do
      get "/api/v1/appointments/available", params: { doctor_id: doctor.id, date: Date.today.to_s }
      
      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json).to be_an(Array)
    end
  end
end
