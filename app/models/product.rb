class Product < ApplicationRecord
  belongs_to :sub_category
  belongs_to :brand
  belongs_to :seller_profile
  has_many :product_variants, dependent: :destroy
end
