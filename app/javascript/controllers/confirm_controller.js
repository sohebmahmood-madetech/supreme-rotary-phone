import { Controller } from "@hotwired/stimulus"
import Swal from "sweetalert2"

// Wrap a button_to form: <form data-controller="confirm" data-action="submit->confirm#ask" data-confirm-message-value="...">
export default class extends Controller {
  static values = { message: { type: String, default: "Are you sure?" } }

  async ask(event) {
    if (this.confirmed) return
    event.preventDefault()

    const result = await Swal.fire({
      title: this.messageValue,
      icon: "warning",
      showCancelButton: true,
      confirmButtonText: "Yes, delete it",
      confirmButtonColor: "#dc2626"
    })

    if (result.isConfirmed) {
      this.confirmed = true
      this.element.requestSubmit()
    }
  }
}
