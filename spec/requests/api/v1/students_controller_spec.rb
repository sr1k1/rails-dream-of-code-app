require 'rails_helper'

RSpec.describe "Api::V1::Students", type: :request do
  describe "POST /api/v1/students" do

    # Valid student
    let(:valid_attributes) do
      {
        student: {
          first_name: Faker::Name.first_name,
          last_name: Faker::Name.last_name,
          email: 'validstudent@example.com'
        }
      }
    end

    # Invalid students
    let(:missing_name) do
      {
        student: {
          last_name: Faker::Name.last_name,
          email: 'invalidstudent1@example.com'
        }
      }
    end

    let(:missing_email) do
      {
        student: {
          first_name: Faker::Name.first_name,
          last_name: Faker::Name.last_name
        }
      }
    end

    let(:incorrect_hash_key) do
      {
        estudiante: {
          first_name: Faker::Name.first_name,
          last_name: Faker::Name.last_name,
          email: 'invalidstudent3@example.com'
        }
      }
    end


    it "creates a new student" do
      expect {
        post '/api/v1/students', params: valid_attributes
      }.to change(Student, :count).by(1)

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)['student']['email']).to eq("validstudent@example.com")
    end

    it "cannot create student with duplicate email" do
      post '/api/v1/students', params: valid_attributes

      expect {
        post '/api/v1/students', params: valid_attributes
    }.to change(Student, :count).by(0)

    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)['errors']).to eq(["Email has already been taken"])
    end

    it "cannot create student missing a name attribute" do
      expect {
        post '/api/v1/students', params: missing_name
    }.to change(Student, :count).by(0)

    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)['errors']).to eq(["First name can't be blank"])
    end

    it "cannot create student missing an email attribute" do
      expect {
        post '/api/v1/students', params: missing_email
    }.to change(Student, :count).by(0)

    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)['errors']).to eq(["Email can't be blank"])
    end

    it "cannot create student where the object hash key is not 'student'" do
      expect {
        post '/api/v1/students', params: incorrect_hash_key
    }.to change(Student, :count).by(0)

    expect(response).to have_http_status(:bad_request)
    end
  end
end
