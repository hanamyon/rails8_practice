class PerfumesController < ApplicationController
  def new
    @perfume = Perfume.new
  end

  def create
    @perfume = Perfume.new
    @perfume.question = [
      params[:perfume][:q1],
      params[:perfume][:q2],
      params[:perfume][:q3],
      params[:perfume][:q4]
    ].join

    if @perfume.save
      redirect_to perfume_path(@perfume)
    else
      render :new
    end
  end

  def show
  @perfume = Perfume.find(params[:id])

  tag_map = {
    "1111" => "JPOP",
    "1112" => "KPOP",
    "1121" => "洋楽",
    "1122" => "邦楽",
    "1211" => "アニソン"
  }

  # 👇 view と link_to 用
  @tag_name = tag_map[@perfume.question]

  # 👇 関連投稿表示用
  @tweets =
    if @tag_name.present?
      Tweet.joins(:tags)
           .where(tags: { name: @tag_name })
    else
      []
    end
end

end