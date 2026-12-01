class PagesController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:send_year_in_review]

  def gdpr
  end

  def send_year_in_review
    YearInReviewMailer.send_review.deliver_later
    render json: { ok: true }
  end
end
