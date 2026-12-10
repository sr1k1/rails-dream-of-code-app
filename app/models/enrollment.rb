class Enrollment < ApplicationRecord
  belongs_to :course
  belongs_to :student
  has_many :mentor_enrollment_assignments

  def is_past_application_deadline
    # find enrollee creation date
    enrolled_date = self.created_at

    # find associated course deadline
    course_deadline = self.course.trimester.application_deadline

    return enrolled_date > course_deadline
  end

  def get_student_name
    "#{self.student.first_name} #{self.student.last_name}"
  end
end
