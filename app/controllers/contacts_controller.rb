class ContactsController < ApplicationController
    def new
      # แสดงฟอร์ม
    end
  
    def create
      email = params[:email]
      message = params[:message]

    #   # ส่งงานไปที่ Sidekiq
    #   ContactEmailJob.perform_later(email, message)

      ContactMailer.send_contact_email(email, message).deliver_later
  
      redirect_to root_path, notice: "Email has been sent!"
    end
  end
  