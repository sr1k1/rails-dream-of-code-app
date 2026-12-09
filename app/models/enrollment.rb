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
end
