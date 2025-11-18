module ApplicationHelper
  include Pagy::Frontend

  # 格式化日期时间
  def format_datetime(datetime, format: :long)
    return '-' if datetime.blank?

    I18n.l(datetime, format: format)
  end

  # 格式化日期
  def format_date(date, format: :long)
    return '-' if date.blank?

    I18n.l(date, format: format)
  end

  # Flash消息的CSS类
  def flash_class(type)
    case type.to_sym
    when :notice
      "bg-blue-100 border-blue-500 text-blue-900"
    when :success
      "bg-green-100 border-green-500 text-green-900"
    when :error, :alert
      "bg-red-100 border-red-500 text-red-900"
    when :warning
      "bg-yellow-100 border-yellow-500 text-yellow-900"
    else
      "bg-gray-100 border-gray-500 text-gray-900"
    end
  end
end
