class TrimestersController < ApplicationController

  def index
    @trimesters = Trimester.all
  end

  def show
    @trimester = Trimester.find_by(id: params[:id])
  end

  def edit
  end

  def update
  end

end