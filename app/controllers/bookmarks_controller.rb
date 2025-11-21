class BookmarksController < ApplicationController
  before_action :set_list, only: [:new, :create]

  def new
    @bookmark = Bookmark.new
  end

  def create
    @bookmark = Bookmark.new(bookmark_params)
    @bookmark.list = @list

    if @bookmark.save
      redirect_to list_path(@list), notice: "Film ajouté à la liste"
    else
      # IMPORTANT : on re-render 'new', pas 'lists/show'
      render :new, status: :unprocessable_entity
      # (le warning te dit juste que :unprocessable_entity sera renommé plus tard,
      # mais le test s'en fiche, c'est OK)
    end
  end

  def destroy
    @bookmark = Bookmark.find(params[:id])
    @bookmark.destroy
    redirect_to list_path(@bookmark.list), notice: "Bookmark supprimé 🗑️"
  end

  private

  def set_list
    @list = List.find(params[:list_id])
  end

  def bookmark_params
    params.require(:bookmark).permit(:movie_id, :comment)
  end
end
