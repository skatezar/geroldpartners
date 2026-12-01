class YearInReviewMailer < ApplicationMailer
  def send_review
    mail(
      to: 'laurenz@geroldpartners.com',
      subject: 'Gerold & Partners — Year in Review 2026'
    )
  end
end
