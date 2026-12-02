import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["template", "container"]

  addChild(event) {
    event.preventDefault()
    const content = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, new Date().getTime())
    this.containerTarget.insertAdjacentHTML('beforeend', content)
  }

  removeChild(event) {
    event.preventDefault()
    const wrapper = event.target.closest(".child-form-group")
    
    // If this is a persisted record, mark it for destruction
    const destroyInput = wrapper.querySelector("input[name*='_destroy']")
    if (destroyInput) {
      destroyInput.value = "1"
      wrapper.style.display = "none"
    } else {
      // Otherwise just remove it from DOM
      wrapper.remove()
    }
  }
}
