class PostsController < ApplicationController
  before_action :authenticate_user!

  def index
    @categories = Category.all
    @posts = Post.includes(:user, :category).order(created_at: :desc)

    # Φιλτράρισμα ανά κατηγορία
    if params[:category_id].present?
      @posts = @posts.where(category_id: params[:category_id])
    end

    # Αναζήτηση με λέξη-κλειδί
    if params[:q].present?
      @posts = @posts.where("title ILIKE ? OR content ILIKE ?", 
        "%#{params[:q]}%", "%#{params[:q]}%")
    end
  end

  def new
    @post = Post.new
    @categories = Category.all
  end

  def create
    @post = current_user.posts.build(post_params)
    @categories = Category.all

    if @post.save
      redirect_to posts_path, notice: "Το post δημιουργήθηκε επιτυχώς!"
    else
      render :new
    end
  end

  def show
    @post = Post.find(params[:id])
  end

  private

  def post_params
    params.require(:post).permit(:title, :content, :category_id)
  end
end
