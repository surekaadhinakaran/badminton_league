class MatchesController < ApplicationController
  def new
    @players = Player.all
  end

  def create
    winner = Player.find(params[:match][:winner_id])
    loser = Player.find(params[:match][:loser_id])

    if winner == loser
      redirect_to new_match_path, alert: "Winner and loser can't be the same player."
    else
      Match.create(winner: winner, loser: loser)
      redirect_to players_path, notice: "Match recorded!"
    end
  end
end
