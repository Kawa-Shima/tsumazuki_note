class Post < ApplicationRecord
  belongs_to :user
  belongs_to :best_answer, class_name: "Solution", optional: true
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags
  has_many :solutions, dependent: :destroy
  validates :title, presence: true
  validates :content, presence: true
  validate :best_answer_belongs_to_post
  enum :status, { unresolved: 0, resolved: 1 }
  enum :category, { ruby: 0, rails: 1, html: 2, css: 3, javascript: 4, git: 5, docker: 6, other: 7 }
  attr_accessor :tag_names
  after_save :save_tags, if: -> { !tag_names.nil? }

  def save_tags
    names = tag_names.to_s.split(",").map(&:strip).reject(&:blank?).uniq

    tags = names.map do |name|
      Tag.find_or_create_by!(name: name)
    end
    self.tags = tags
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[title content category status]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[tags]
  end

private
   def best_answer_belongs_to_post
      if best_answer.present? && best_answer.post_id != id
        errors.add(:best_answer, "はこの投稿に属していません。")
      end
    end
end
