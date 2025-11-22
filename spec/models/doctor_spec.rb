require 'rails_helper'

RSpec.describe Doctor, type: :model do
  it "is valid with valid attributes" do
    doctor = Doctor.new(name: "Dr. Who", speciality: "Time Travel")
    expect(doctor).to be_valid
  end

  it "is not valid without a name" do
    doctor = Doctor.new(name: nil)
    expect(doctor).to_not be_valid
  end

  it "is not valid without a speciality" do
    doctor = Doctor.new(speciality: nil)
    expect(doctor).to_not be_valid
  end
end
