require 'rails_helper'

RSpec.describe "Mentors", type: :request do
  describe "GET /mentors" do
    context 'mentors do not exist' do
        it 'returns a page containing names of no mentors' do
            get "/mentors"
            # expect(response.body).not_to include( "<p>")
            puts response.body
        end
        
    end
    context 'mentors exist' do
      before do
        (1..2).each do |i|
          Mentor.create!(
                first_name: "Finn #{i}",
                last_name: "Human",
                email: "finn#{i}thehuman@test.com",
                max_concurrent_students: 25
          )
        end
      end

      it 'returns a page containing names of all current mentors' do
        get '/mentors'
        expect(response.body).to include('Finn 1')
        expect(response.body).to include('Finn 2')
      end
    end
  end

  describe "GET /mentors/:id" do
    context 'information on the individual mentor found' do 
        before do
            Mentor.create!(
                    first_name: "Finn",
                    last_name: "Human",
                    email: "finnthehuman@test.com",
                    max_concurrent_students: 25
            )
        end

        it 'returns page with mentor information' do
            get '/mentors/1'
            expect(response.body).to include('Finn')
        end
    end
  end
end