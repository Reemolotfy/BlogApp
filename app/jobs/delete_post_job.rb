class DeletePostJob < ApplicationJob
  queue_as :default

  def perform(post_id)
    post = Post.find_by(id: post_id)
    if post && post.updated_at <= 1.hours.ago
      post.destroy
      Rails.logger.info "Post ##{post.id} was deleted after 24 hours from last update."
    end
  end
end