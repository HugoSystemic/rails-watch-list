class Movie < ApplicationRecord
  has_many :bookmarks        # <= AUCUN dependent ici
  has_many :lists, through: :bookmarks

  validates :title, presence: true, uniqueness: true
  validates :overview, presence: true
end
