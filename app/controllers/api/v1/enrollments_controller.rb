class Api::V1::EnrollmentsController < ApplicationController
    def index
        this_course_id = params[:course_id]

        # Get enrollments for course
        enrollments_for_course = Enrollment.where(course_id: this_course_id)

        # Build enrollment hash
        student_enrollments = []
        
        enrollments_for_course.each do |enrollment|
            student_enrollments << {
                id: enrollment.id,
                studentId: enrollment.student_id,
                studentFirstName: enrollment.student.first_name,
                studentLastName: enrollment.student.last_name,
                finalGrade: enrollment.final_grade
            }
        end

        enrollments_hash = {
                enrollments: student_enrollments
            }

    render json: enrollments_hash, status: :ok
    end

end