class TrimestersController < ApplicationController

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
    trimester_id = 0
    if !@trimester 
      trimester_id = nil
    else
      trimester_id = @trimester.id
    end

    # Manually verify that application_deadline is in request parameter
    filtered_params = {}
    if params.key?(:trimester)
      if params[:trimester].key?(:application_deadline)
        filtered_params = params[:trimester][:application_deadline]
      end
    end
    # ----------------------

    respond_to do |format|
      if @trimester.update({id: trimester_id, application_deadline: filtered_params})
        format.html { redirect_to @trimester, notice: "Coding class was successfully updated." }
        format.json { render :show, status: :ok, location: @trimester }
      elsif !trimester_id
        format.html { render :edit, status: :not_found }
        format.json { render json: @trimester.errors, status: :not_found }
      else
        format.html { render :edit, status: :bad_request }
        format.json { render json: @trimester.errors, status: :bad_request }
      end
    end
  end

end