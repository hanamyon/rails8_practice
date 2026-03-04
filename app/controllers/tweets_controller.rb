class TweetsController < ApplicationController
    before_action :authenticate_user!

    def index
  @tweets = Tweet.all

  # ① 診断結果・タグリンク（単一タグ）
  if params[:tag].present?
    @tweets = @tweets.joins(:tags)
                     .where(tags: { name: params[:tag] })

  # ② タグ検索（複数選択）
  elsif params[:tag_ids].present?
    selected_tags = params[:tag_ids]
                  .select { |_, v| v.to_s == "1" }
                  .keys


    if selected_tags.any?
      @tweets = Tweet.joins(:tags)
                     .where(tags: { name: selected_tags })
                     .group("tweets.id")
                     .having("COUNT(tags.id) = ?", selected_tags.size)
    end
  end
end


    def new
        @tweet = Tweet.new
    end

    def create
        tweet = Tweet.new(tweet_params)

        tweet.user_id = current_user.id

        if tweet.save
            redirect_to :action => "index"
        else
            redirect_to :action => "new"
        end
    end

    def show
        @tweet = Tweet.find(params[:id])
    end

    def edit
        @tweet = Tweet.find(params[:id])
    end

    def update
        tweet = Tweet.find(params[:id])
        if tweet.update(tweet_params)
            redirect_to :action => "show", :id => tweet.id
        else
            redirect_to :action => "new"
        end
    end

    def destroy
        tweet = Tweet.find(params[:id])
        tweet.destroy
        redirect_to action: :index
    end

    private
    def tweet_params
        params.require(:tweet).permit(:body, :video, :image, :rate, tag_ids: [])
    end
end
