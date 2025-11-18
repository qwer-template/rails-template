class ApplicationRecord < ActiveRecord::Base
  self.abstract_class = true

  # Adjust default sort order
  self.implicit_order_column = :created_at

  # Common scopes available to all models
  scope :recent, -> { order(created_at: :desc) }
  scope :oldest, -> { order(created_at: :asc) }
  scope :updated_recently, -> { order(updated_at: :desc) }

  # Find records created within a time range
  scope :created_between, ->(start_time, end_time) {
    where(created_at: start_time..end_time)
  }

  # Find records updated within a time range
  scope :updated_between, ->(start_time, end_time) {
    where(updated_at: start_time..end_time)
  }

  # Find records created today
  scope :created_today, -> { where('created_at >= ?', Time.current.beginning_of_day) }

  # Find records created this week
  scope :created_this_week, -> { where('created_at >= ?', Time.current.beginning_of_week) }

  # Find records created this month
  scope :created_this_month, -> { where('created_at >= ?', Time.current.beginning_of_month) }
end