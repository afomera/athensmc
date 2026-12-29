module Admin
  class ServersController < Admin::BaseController
    before_action :set_server, only: [:show, :edit, :update]

    def index
      @servers = ::Server.all
    end

    def new
      @server = Server.new
    end

    def create
      @server = Server.new(server_params)

      if @server.save
        flash[:success] = "Server has been added"
        redirect_to admin_servers_path
      else
        render :new, status: :unprocessable_content
      end
    end

    def show
    end

    def edit
    end

    def update
      if @server.update(server_params)
        flash[:success] = "Server has been updated"
        redirect_to admin_servers_path
      else
        render :edit, status: :unprocessable_content
      end
    end

    private

    def set_server
      @server = Server.find(params[:id])
    end

    def server_params
      params.require(:server).permit(
        :name,
        :ip,
        :game_port,
        :rcon_port,
        :query_port,
        :rcon_password,
        :ssh_username,
        :directory
      )
    end
  end
end
