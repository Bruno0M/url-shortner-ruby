class LinksController < ApplicationController
    before_action :require_authentication
    before_action :set_link, only: [ :show, :edit, :update, :destroy ]

    def index
        @links = Current.user.links
    end

    def show
    end

    def new
      @link = Current.user.links.new
    end

  def create
    @link = Current.user.links.new(link_params)
    if @link.save
      redirect_to links_path, notice: "Link criado com sucesso!"
    else
      render :new
    end
  end

  def edit
  end

  def update
  end

  def destroy
  end

  def redirect_short
    @link = Link.find_by(short_code: params[:short_code])
    if @link && @link.user == Current.user
      redirect_to @link.original_url, allow_other_host: true
    else
      render plain: "Link não encontrado ou acesso não autorizado", status: :not_found
    end
  end

  private

  def set_link
    @link = Current.user.links.find(params[:id])
  end

  def link_params
    params.require(:link).permit(:original_url)
  end
end
