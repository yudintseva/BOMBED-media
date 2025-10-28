class Post < ApplicationRecord
  enum :status, { draft: 0, published: 1 }, default: :draft

  belongs_to :user, optional: true
  belongs_to :category
  has_many :attachments, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :ensure_slug_generated

  scope :published, -> { where(status: :published) }
  scope :recent, -> { order(Arel.sql("COALESCE(published_at, created_at) DESC")) }

  private

  def ensure_slug_generated
    return if title.blank?

    # 👇 Явная транслитерация кириллицы вручную (чтобы обойти баг ActiveSupport)
    cyrillic_map = {
      "а"=>"a","б"=>"b","в"=>"v","г"=>"g","д"=>"d","е"=>"e","ё"=>"e","ж"=>"zh","з"=>"z","и"=>"i",
      "й"=>"y","к"=>"k","л"=>"l","м"=>"m","н"=>"n","о"=>"o","п"=>"p","р"=>"r","с"=>"s","т"=>"t",
      "у"=>"u","ф"=>"f","х"=>"h","ц"=>"ts","ч"=>"ch","ш"=>"sh","щ"=>"sch","ъ"=>"","ы"=>"y","ь"=>"",
      "э"=>"e","ю"=>"yu","я"=>"ya"
    }

    transliterated = title.downcase.chars.map { |ch| cyrillic_map[ch] || ch }.join
    self.slug = transliterated.parameterize if slug.blank? || slug.strip.empty?

    Rails.logger.info ">>> Итоговый slug: #{slug.inspect}"
  end
end

