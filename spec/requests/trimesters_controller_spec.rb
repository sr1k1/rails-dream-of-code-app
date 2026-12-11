require 'rails_helper'

RSpec.describe "Trimesters", type: :request do
  describe "GET /trimesters" do
    context 'trimesters exist' do
      before do
        (1..2).each do |i|
          Trimester.create!(
            term: "Term #{i}",
            year: '2025',
            start_date: '2025-01-01',
            end_date: '2025-01-01',
            application_deadline: '2025-01-01',
          )
        end
      end

      it 'returns a page containing names of all trimesters' do
        get '/trimesters'
        expect(response.body).to include('Term 1 2025')
        expect(response.body).to include('Term 2 2025')
      end
    end

    context 'trimesters do not exist' do
        it 'returns a page containing names of no trimesters' do
            get "/trimesters"
            expect(response.body).not_to include( "<li>")
        end
        
    end
  end

  describe "GET /trimesters/:id/edit" do
    before do
        Trimester.create(
          year: '2025',
          term: 'Winter',
          start_date: '2025-01-01',
          end_date: '2025-04-30',
          application_deadline: '2024-12-15'
        )
      end
    it 'returns a page containing application deadline label' do
      get "/trimesters/1/edit"
      expect(response.body).to include("<label")
      expect(response.body).to include('for="trimester_application_deadline"')
    end
  end

  describe "PUT /trimesters/:id", type: :request do
    before do
        Trimester.create(
          year: '2025',
          term: 'Winter',
          start_date: '2025-01-01',
          end_date: '2025-04-30',
          application_deadline: '2024-12-15'
        )
      end

    it 'successful update on valid application_deadline, valid trimester_id' do
      real_params = {
        id: 1,
        trimester: { 
          application_deadline: "2024-12-16" }
      }
      put "/trimesters/1", params: real_params
      expect(Trimester.find_by(id: 1).application_deadline.to_s).to eq("2024-12-16")
    end
    it 'no application_deadline' do
      real_params = {
        id: 1,
      }
      put "/trimesters/1", params: real_params
      expect(response).to have_http_status(:bad_request)
    end
    it 'invalid application_deadline' do
      real_params = {
        id: 1,
        trimester: { 
          application_deadline: "flakey" }
      }
      put "/trimesters/1", params: real_params
      expect(response).to have_http_status(:bad_request)
    end
    it 'trimester_id does not exist' do
      real_params = {
        id: 100,
        trimester: { 
          application_deadline: "2024-12-16" }
      }
      put "/trimesters/100", params: real_params
      expect(response).to have_http_status(:not_found)
    end
  end



end