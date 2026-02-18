import consumer from "./consumer"

document.addEventListener("turbo:load", () => {
  consumer.subscriptions.create("NotificationChannel", {
    received(data) {
      const container = document.getElementById("notifications")
      if (container) {
        container.insertAdjacentHTML("afterbegin", data)
      }
    }
  })
})
