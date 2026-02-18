class ContactsController < ApplicationController
  before_action :authenticate_user!

  # Λίστα επαφών
  def index
    @contacts = current_user.added_contacts || []
    @users = User.where.not(id: current_user.id)
  end

  # Προσθήκη επαφής
  def create
    contact = current_user.contacts.build(contact_user_id: params[:contact_user_id])

    if contact.save
      redirect_to users_path, notice: "Ο χρήστης προστέθηκε στις επαφές!"
    else
      redirect_to users_path, alert: contact.errors.full_messages.to_sentence
    end
  end

  # Αφαίρεση επαφής
  def destroy
    contact = current_user.contacts.find_by(contact_user_id: params[:id])

    if contact
      contact.destroy
      redirect_to contacts_path, notice: "Η επαφή αφαιρέθηκε."
    else
      redirect_to contacts_path, alert: "Δεν βρέθηκε η επαφή."
    end
  end
end
