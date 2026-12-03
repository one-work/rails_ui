import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['targets']
  static values = {
    ident: String
  }

  targetsTargetConnected(target) {
    console.debug('get ident', this.ident)
    if (this.ident) {
      target.innerText = this.ident.targets
    }
  }

  get ident() {
    return application.router.modulesByIdentifier.get(this.identValue).controllerConstructor
  }

}
