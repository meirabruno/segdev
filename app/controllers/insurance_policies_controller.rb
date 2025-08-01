class InsurancePoliciesController < ApplicationController
  before_action :authenticate_user!

  def index
    if current_user.admin? || current_user.operator?
      @insurance_policies = InsurancePolicy.all
    else
      @insurance_policies = current_user.insurance_policies
    end
  end

  def new
    @insurance_policy = InsurancePolicy.new
    authorize @insurance_policy
  end

  def create
    @insurance_policy = InsurancePolicy.new(insurance_policy_params)
    authorize @insurance_policy
    if @insurance_policy.save
      flash[:notice] = "Apólice criada com sucesso"
      redirect_to authenticated_root_path
    else
      flash.now[:alert] = @insurance_policy.errors.full_messages.join(', ')
      render :new
    end
  end

  def edit
    @insurance_policy = InsurancePolicy.find(params[:id])
    authorize @insurance_policy
  end

  def update
    @insurance_policy = InsurancePolicy.find(params[:id])
    authorize @insurance_policy
    if @insurance_policy.update(insurance_policy_params)
      flash[:notice] = "Apólice atualizada com sucesso"
      redirect_to authenticated_root_path
    else
      flash.now[:alert] = @insurance_policy.errors.full_messages.join(', ')
      render :edit
    end
  end

  def active
    @insurance_policy = InsurancePolicy.find(params[:id])
    authorize @insurance_policy
    @insurance_policy.status = 'active'
    if @insurance_policy.save
      flash[:notice] = "Apólice ativada com sucesso"
      redirect_to authenticated_root_path
    else
      flash[:alert] = "Não foi possível ativar a apólice"
      redirect_to authenticated_root_path
    end
  end

  def inactive
    @insurance_policy = InsurancePolicy.find(params[:id])
    authorize @insurance_policy
    @insurance_policy.status = 'inactive'
    if @insurance_policy.save
      flash[:notice] = "Apólice desativada com sucesso"
      redirect_to authenticated_root_path
    else
      flash[:alert] = "Não foi possível desativar a apólice"
      redirect_to authenticated_root_path
    end
  end

  private

  def insurance_policy_params
    params.require(:insurance_policy).permit(:number, :status, :user_id, :start_date, :end_date)
  end
end