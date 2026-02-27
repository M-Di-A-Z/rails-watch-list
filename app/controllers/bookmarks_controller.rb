class BookmarksController < ApplicationController
  # TODO: coder les actions du controller (inex, show, new; create; update etc)
  #
  # def index
  #   @bookmarks = Bookmark.all
  # end

  def show
    @bookmark = Bookmark.find(params[:id])
  end

  def new
    @bookmark = Bookmark.new
    @list = List.find(params[:list_id])
  end

  def create
    @bookmark = Bookmark.new(bookmark_params)
    @bookmark.movie = @movie
    @bookmark.list = @list
    if @bookmark.save
      redirect_to list_path(@bookmark.list)
    else
      render :new, statut: :unprocessable_content
    end
  end

  def bookmark_params
    params.require(:bookmark).permit(:comment, :movie_id)
  end

  def destroy
    @bookmarks = Bookmark.find()
    @bookmark.delete
    @bookmark.save
  end

  private

end
