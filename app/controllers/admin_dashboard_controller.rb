class AdminDashboardController < ApplicationController
    before_action :require_admin

    def index
        @current_trimester = Trimester.where("start_date <= ?", Date.today - 18.months).where("end_date >= ?", Date.today - 18.months).first
        @upcoming_trimester = Trimester.where("start_date >= ?", Date.today - 18.months).where("start_date <= ?", Date.today - 18.months + 6.months).first
    end
end