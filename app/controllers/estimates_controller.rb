class EstimatesController < ApplicationController
  before_action :set_estimate, only: %i[ show edit update destroy ]

  # GET /estimates or /estimates.json
  def index
    @estimates = Estimate.all
  end

  # GET /estimates/1 or /estimates/1.json
  def show
  end

  # GET /estimates/new
  def new
    @estimate = Estimate.new
  end

  # GET /estimates/1/edit
  def edit
  end

  # POST /estimates or /estimates.json
  def create
    @estimate = Estimate.new(estimate_params)

    respond_to do |format|
      if @estimate.save
        format.html { redirect_to @estimate, notice: "Estimate was successfully created." }
        format.json { render :show, status: :created, location: @estimate }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @estimate.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /estimates/1 or /estimates/1.json
  def update
    respond_to do |format|
      if @estimate.update(estimate_params)
        format.html { redirect_to @estimate, notice: "Estimate was successfully updated." }
        format.json { render :show, status: :ok, location: @estimate }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @estimate.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /estimates/1 or /estimates/1.json
  def destroy
    @estimate.destroy!

    respond_to do |format|
      format.html { redirect_to estimates_path, status: :see_other, notice: "Estimate was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_estimate
      @estimate = Estimate.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def estimate_params
      params.expect(estimate: [ :event_id, :estimate_type_id, :user_id, :metric, :estimate_at, :confidence, :ip_address, :user_agent ])
    end
end
