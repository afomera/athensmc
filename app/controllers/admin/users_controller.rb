# Admin::UsersController
class Admin::UsersController < Admin::BaseController
  def index
    @users = User.order(:id).filter_search(params[:q]).paginate(page: params[:page], per_page: params[:per_page])
    authorize [:admin, @users]
  end

  def show
    @user = User.find(params[:id])
    authorize [:admin, @user]
  end

  def email_list
    @users = User.all.order("id ASC")
    authorize [:admin, @users]
  end
end
