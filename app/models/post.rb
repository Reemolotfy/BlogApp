class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags

  validates :title, :content, presence: true
  validate :must_have_at_least_one_tag

  after_update :schedule_deletion

  private

  def must_have_at_least_one_tag
    errors.add(:tags, "must have at least one tag") if tags.empty?
  end

  def schedule_deletion
    DeletePostJob.set(wait: 24.hours).perform_later(self.id)
  end
end
