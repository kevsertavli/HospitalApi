class Appointment < ApplicationRecord
  belongs_to :doctor
  belongs_to :patient

  validates :start_time, presence: true
  validates :end_time, presence: true
  validates :reason, presence: true
  validate :end_time_after_start_time
  validate :no_overlap

  enum :status, { scheduled: 'scheduled', cancelled: 'cancelled', completed: 'completed' }

  private

  def end_time_after_start_time
    return if end_time.blank? || start_time.blank?

    if end_time < start_time
      errors.add(:end_time, "must be after the start time")
    end
  end

  def no_overlap
    return if doctor.nil? || start_time.blank? || end_time.blank?

    overlapping_appointments = doctor.appointments.where.not(id: id).where(
      "start_time < ? AND end_time > ?", end_time, start_time
    )

    if overlapping_appointments.exists?
      errors.add(:base, "The doctor is already booked for this time slot")
    end
  end
end
