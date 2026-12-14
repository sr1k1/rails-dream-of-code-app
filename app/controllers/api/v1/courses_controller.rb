class Api::V1::CoursesController < ApplicationController
    def index

        # Locate courses in the current trimester
        @current_trimester = Trimester.where("start_date <= ?", Date.today - 18.months).where("end_date >= ?", Date.today - 18.months).first
        @current_trimester_courses = Course.where(trimester_id: @current_trimester.id)

        # Create list and store hash of each active class
        course_list = []

        @current_trimester_courses.each do |course|
            course_list << {
                id: course.id,
                title: course.coding_class.title,
                application_deadline: course.trimester.application_deadline,
                start_date: course.trimester.start_date,
                end_date: course.trimester.end_date
            }
        end

        courses_hash = {
            courses: course_list
    }

    render json: courses_hash, status: :ok
    end
end