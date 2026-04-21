class RoomsController < ApplicationController
  def index
    @rooms = Room.all
  end

  def new
    @room = Room.new
  end

  def create
    @room = Room.new(params.require(:user).permit(:name, :introduction, :price, :address))
    if @room.save
      flash[:notice] = "ルーム登録完了しました"
      redirect_to :rooms
    else
      render "new", status: :unprocessable_entity
    end
  end

  def show
  end

  def destroy
  end
end
