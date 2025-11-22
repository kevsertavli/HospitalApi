class AppointmentSerializer < ActiveModel::Serializer
  attributes :id, :start_time, :end_time, :status, :reason
  belongs_to :doctor
  belongs_to :patient
end
