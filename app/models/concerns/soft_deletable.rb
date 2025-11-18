# frozen_string_literal: true

# Soft delete concern using Discard gem
# Usage:
#   class Post < ApplicationRecord
#     include SoftDeletable
#   end
#
# This provides:
#   - Post.kept # returns non-deleted records
#   - Post.discarded # returns deleted records
#   - post.discard # soft delete
#   - post.undiscard # restore
#   - post.discarded? # check if deleted
#
module SoftDeletable
  extend ActiveSupport::Concern

  included do
    include Discard::Model

    # Default scope to only show kept (non-deleted) records
    # Comment this out if you want to show all records by default
    # default_scope -> { kept }

    # Scopes
    scope :with_discarded, -> { unscope(where: :discarded_at) }
  end

  class_methods do
    # Find records including soft deleted ones
    def find_with_discarded(id)
      with_discarded.find(id)
    end
  end
end
