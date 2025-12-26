import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["star", "input"]

  select(event) {
    const value = event.target.dataset.ratingValue
    this.inputTarget.value = value
    this.updateStars(value)
  }

  updateStars(value) {
    this.starTargets.forEach((star, index) => {
      star.style.color = index < value ? "#f5b301" : "#ccc"
    })
  }
}
