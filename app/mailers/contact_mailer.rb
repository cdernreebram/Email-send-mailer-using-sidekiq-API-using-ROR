class ContactMailer < ApplicationMailer
    def send_contact_email(email, message)
      @message = message
      mail(to: email, subject: "New Contact Message by sidekiq")
    end
end
  