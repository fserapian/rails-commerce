import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["panel"]

  connect() {
    this.openOnCartChange = () => this.open()
    window.addEventListener("cart:open", this.openOnCartChange)
  }

  disconnect() {
    window.removeEventListener("cart:open", this.openOnCartChange)
  }

  open() {
    this.panelTarget.classList.remove("translate-x-full")
    this.panelTarget.classList.add("translate-x-0")
  }

  close() {
    this.panelTarget.classList.add("translate-x-full")
    this.panelTarget.classList.remove("translate-x-0")
  }
}
