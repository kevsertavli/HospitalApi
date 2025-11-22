# Clear existing data
Appointment.destroy_all
Doctor.destroy_all
Patient.destroy_all

# Create Doctors
dr_house = Doctor.create!(name: "Dr. Gregory House", speciality: "Diagnostician")
dr_wilson = Doctor.create!(name: "Dr. James Wilson", speciality: "Oncology")
dr_cameron = Doctor.create!(name: "Dr. Allison Cameron", speciality: "Immunology")

# Create Patients
john = Patient.create!(name: "John Doe", phone: "555-1234", birthdate: "1980-01-01", email: "john@example.com")
jane = Patient.create!(name: "Jane Smith", phone: "555-5678", birthdate: "1985-05-05", email: "jane@example.com")

# Create Appointments
Appointment.create!(
  doctor: dr_house,
  patient: john,
  start_time: DateTime.now + 1.day + 10.hours,
  end_time: DateTime.now + 1.day + 11.hours,
  reason: "Leg pain",
  status: "scheduled"
)

puts "Seeding completed!"
