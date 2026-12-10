require 'rails_helper'

RSpec.describe 'CourseList', type: :request do
  describe 'GET /CourseList' do
    before do
     current_trimester = Trimester.create!(
       term: 'Current term',
       year: Date.today.year.to_s,
       start_date: Date.today - 1.day - 18.months,
       end_date: Date.today + 2.months - 18.months,
       application_deadline: Date.today - 16.days - 18.months
     )
     # Define past_trimester here and uncomment it when you're ready.
     past_trimester = Trimester.create!(
        term: 'Past term',
        year: Date.today.year.to_s,
        start_date: Date.today - 3.months - 18.months,
        end_date: Date.today - 1.month - 18.months,
        application_deadline: Date.today - 4.months - 18.months
     )
     upcoming_trimester = Trimester.create!(
        term: 'Upcoming term',
        year: Date.today.year.to_s,
        start_date: Date.today + 5.months - 18.months,
        end_date: Date.today + 7.months - 18.months,
        application_deadline: Date.today + 4.months - 18.months
     )
   end

    it 'returns a 200 OK status' do
      get "/dashboard"

      expect(response).to have_http_status(:ok)
    end

    it 'displays the current trimester' do
        get "/dashboard"
        expect(response.body).to include("Current term - 2026")
    end

    it 'displays links to the courses in the current trimester' do
    end

    it 'displays the upcoming trimester' do
        get "/dashboard"
        expect(response.body).to include("Upcoming term - 2026")
    end

    it 'displays links to the courses in the upcoming trimester' do
    end

  end
end