class JobsController < ApplicationController

  def index
    @jobs = Job.all 
  end

  def show
    @job = Job.find(params[:id])
  end

  def new 
    @company = Company.find(params[:company_id])
    @job = @company.jobs.build
  end

  def create
    @company = Company.find(params[:company_id])
    @job = @company.jobs.build(job_params)

    if @job.save
      redirect_to @company
    else 
      render :new
    end

    private
    
    def job_params
      params.require(:job).permit(:title, :description)
    end
  
end
