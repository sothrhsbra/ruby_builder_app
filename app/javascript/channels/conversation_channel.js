import consumer from "./consumer"

document.addEventListener("turbo:load", () => {
  const messagesDiv = document.getElementById("messages")
  if (!messagesDiv) return

  const conversationId = messagesDiv.dataset.conversationId
  if (!conversationId) return

  consumer.subscriptions.create(
    { channel: "ConversationChannel", conversation_id: conversationId },
    {
      received(data) {
        messagesDiv.insertAdjacentHTML("beforeend", data)
        messagesDiv.scrollTop = messagesDiv.scrollHeight
      }
    }
  )
})
