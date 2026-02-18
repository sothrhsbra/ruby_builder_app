class ConversationsController < ApplicationController
  before_action :authenticate_user!

  def create
  other_user = User.find(params[:user_id])

  # Έλεγχος αν είναι στις επαφές
  unless current_user.added_contacts.include?(other_user)
    redirect_to contacts_path, alert: "Ο χρήστης δεν είναι στις επαφές σας."
    return
  end

  # Βρίσκουμε υπάρχουσα 1-1 conversation
  conversation = Conversation
    .joins(:conversation_users)
    .where(is_group: false)
    .where(conversation_users: { user_id: [current_user.id, other_user.id] })
    .group("conversations.id")
    .having("COUNT(conversation_users.user_id) = 2")
    .first

  # Αν δεν υπάρχει, δημιουργούμε
  unless conversation
    conversation = Conversation.create!(is_group: false)
    conversation.users << current_user
    conversation.users << other_user
  end

  redirect_to conversation_path(conversation)
end

  
  def create_group
  @conversation = Conversation.create!(is_group: true)

  # Βάζουμε τον creator
  @conversation.users << current_user

  # Βάζουμε και τους υπόλοιπους users
  users = User.where(id: params[:user_ids])
  @conversation.users << users

  redirect_to conversation_path(@conversation)
  end

  def index
    @conversations = current_user.conversations
  end


  def show
    @conversation = Conversation.find(params[:id])
    @messages = @conversation.messages.order(created_at: :asc)
    @message = Message.new
  end
end
