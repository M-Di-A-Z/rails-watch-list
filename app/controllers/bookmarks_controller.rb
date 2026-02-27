class BookmarksController < ApplicationController
  # TODO: coder les actions du controller (inex, show, new; create; update etc)
  #
  def index
    @bookmarks = Bookmark.all
  end

  def show
    @bookmarks = Bookmark.find(id)
    @bookmark
  end

  def create
    @bookmark = Bookmark.new(bookmark_params)
    @liste = List.find(params[:list_id])
    @bookmark.list = @list
    if @bookmark.save
      @bookmark....

    end

  end
  def bookmark_params
    params.require(:bookmark).permit(:comment, :movie_id)
  end
  def new
    @bookmark = Bookmark.new()

  end

  def destroy
    @bookmarks = Bookmark.find()
    @bookmark.delete
    @bookmark.save
  end

  private

end
