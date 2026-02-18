# class MessagesController < ApplicationController
#   before_action :authenticate_user!

#   def create
#     @conversation = Conversation.find(params[:conversation_id])
    
#     @message = @conversation.messages.build(message_params)
#     @message.user = current_user

#     if @message.save
#       ActionCable.server.broadcast(
#         "conversation_#{@conversation.id}",
#         render_message(@message)
#       )
#       head :ok
#     else
#       render json: { error: "Μήνυμα δεν στάλθηκε" }
#     end
#   end

#   private

#   def message_params
#     params.require(:message).permit(:content)
#   end

#   def render_message(message)
#     ApplicationController.renderer.render(
#       partial: "messages/message",
#       locals: { message: message }
#     )
#   end
# end

class MessagesController < ApplicationController
  before_action :authenticate_user!

  def create
    @conversation = Conversation.find(params[:conversation_id])

    @message = @conversation.messages.build(message_params)
    @message.user = current_user

    if @message.save

      # 🔵 Broadcast για το chat (να εμφανιστεί το μήνυμα real-time)
      ActionCable.server.broadcast(
        "conversation_#{@conversation.id}",
        render_message(@message)
      )

      # 🔔 Δημιουργία notification για ΟΛΟΥΣ εκτός απο τον sender
      (@conversation.users - [current_user]).each do |user|
        notification = Notification.create!(
          user: user,
          message: "Νέο μήνυμα από #{current_user.name || current_user.email}"
        )

        ActionCable.server.broadcast(
          "notifications_#{user.id}",
          render_notification(notification)
        )
      end

      head :ok
    else
      render json: { error: "Μήνυμα δεν στάλθηκε" }
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end

  def render_message(message)
    ApplicationController.renderer.render(
      partial: "messages/message",
      locals: { message: message }
    )
  end

  def render_notification(notification)
    ApplicationController.renderer.render(
      partial: "notifications/notification",
      locals: { notification: notification }
    )
  end
end
