class ApplicationController < ActionController::Base
  include Pagy::Backend

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # allow_browser versions: :modern

  before_action :set_locale

  # Error handling
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActiveRecord::RecordInvalid, with: :record_invalid
  rescue_from ActionController::ParameterMissing, with: :parameter_missing

  private

  def set_locale
    I18n.locale = params[:locale] || I18n.default_locale
  end

  def default_url_options
    { locale: I18n.locale }
  end

  # Error handlers
  def record_not_found
    respond_to do |format|
      format.html { redirect_to root_path, alert: t('messages.not_found') }
      format.json { render json: { error: t('messages.not_found') }, status: :not_found }
    end
  end

  def record_invalid(exception)
    respond_to do |format|
      format.html { redirect_back fallback_location: root_path, alert: exception.record.errors.full_messages.join(', ') }
      format.json { render json: { errors: exception.record.errors }, status: :unprocessable_entity }
    end
  end

  def parameter_missing(exception)
    respond_to do |format|
      format.html { redirect_back fallback_location: root_path, alert: exception.message }
      format.json { render json: { error: exception.message }, status: :bad_request }
    end
  end
end
