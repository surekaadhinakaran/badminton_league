class Player < ApplicationRecord
  has_many :wins, class_name: 'Match', foreign_key: 'winner_id', dependent: :destroy
  has_many :losses, class_name: 'Match', foreign_key: 'loser_id', dependent: :destroy

  def total_wins
    wins.count
  end

  def total_losses
    losses.count
  end
end