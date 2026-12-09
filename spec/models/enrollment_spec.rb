require 'rails_helper'

RSpec.describe Enrollment, type: :model do
  let(:student) {
    Student.create(
      first_name: "John",
      last_name: "Dooby Dooo",
      email: "rehehehehe@test.com"
    )
  }
  let(:coding_class) { 
    CodingClass.create(title: 'Test Class')
  }
  let(:trimester) { 
    Trimester.create(
      year: '2025',
      term: 'Winter',
      start_date: '2025-01-01',
      end_date: '2025-04-30',
      application_deadline: '2024-12-15'
    )
  }
  let(:course) {
    Course.create(coding_class: coding_class,
                  trimester: trimester)
  }
  let(:enrollment) {
    Enrollment.create(
      course: course,
      student: student,
      final_grade: 'completed')
  }

  # Begin spec testing after test db has been set
  describe '.is_past_application_deadline' do
    it 'exists for an enrollment' do
      expect { enrollment.is_past_application_deadline }.not_to raise_error(NoMethodError)
    end

    context 'when the enrollment date has not passed the deadline' do

      # create student whose enrollment date has not passed 
      let(:enrolled_student_1) {
        Student.create!(
          first_name: "Norville",
          last_name: "Rogers",
          email: "nrogers@test.com"
        )
      }

      let(:enrollee1) {
        Enrollment.create(student: enrolled_student_1, course: course, created_at: Time.zone.parse("2024-05-15 12:00:00"))
      }

      it 'returns false' do
        expect(enrollee1.is_past_application_deadline).to eq(false)
      end
    end

    context 'when the enrollment date has passed the deadline' do
      # create student whose enrollment date has not passed 
      let(:enrolled_student_2) {
        Student.create!(
          first_name: "Shaggy",
          last_name: "Rogers",
          email: "theshagster@test.com"
        )
      }

      let(:enrollee2) {
        Enrollment.create(student: enrolled_student_2, course: course, created_at: Time.zone.parse("2026-05-15 12:00:00"))
      }

      it 'returns true' do
        expect(enrollee2.is_past_application_deadline).to eq(true)
      end
    end
  end
end
