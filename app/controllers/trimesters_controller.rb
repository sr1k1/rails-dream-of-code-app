class TrimestersController < ApplicationController
  before_action :require_admin, only: [ :create, :update, :destroy, :edit]

  def index
    @trimesters = Trimester.all
  end

  def show
    @trimester = Trimester.find_by(id: params[:id])
  end

  def edit
    @trimester = Trimester.find_by(id: params[:id])
  end

  def update
    @trimester = Trimester.find_by(id: params[:id])

    # Manually verify that application_deadline is in request parameter
    filtered_params = {}
    if params.key?(:trimester)
      if params[:trimester].key?(:application_deadline)
        filtered_params = params[:trimester][:application_deadline]
      end
    end
    # ----------------------

    respond_to do |format|
      begin
        if @trimester.update({id: @trimester.id, application_deadline: filtered_params})
          format.html { redirect_to @trimester, notice: "Coding class was successfully updated." }
          format.json { render :show, status: :ok, location: @trimester }
        else
          format.html { render :edit, status: :bad_request }
          format.json { render json: @trimester.errors, status: :bad_request }
        end

      rescue NoMethodError
          @trimester = Trimester.new
          format.html { render :show, status: :not_found }
          format.json { render json: @trimester.errors, status: :not_found }
      end
    end
  end

end