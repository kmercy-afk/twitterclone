class Post < ApplicationRecord
        validates :content, presence: { message: "can't be empty" },
                    length: { maximum: 140, too_long: "cannot exceed %{count} characters" }
end
