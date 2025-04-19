class ContactEmailJob < ApplicationJob
  queue_as :default

  def perform(email, message)
    ContactMailer.send_contact_email(email, message).deliver_now
  end
end
