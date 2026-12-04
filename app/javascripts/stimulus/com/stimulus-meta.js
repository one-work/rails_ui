import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['targets', 'values', 'outlets', 'actions']
  static values = {
    ident: String
  }

  targetsTargetConnected(target) {
    if (this.ident) {
      target.innerText = this.ident.targets
    }
  }

  valuesTargetConnected(target) {
    if (this.ident) {
      target.innerText = Object.keys(this.ident.values)
    }
  }

  outletsTargetConnected(target) {
    if (this.ident) {
      target.innerText = this.ident.outlets
    }
  }

  actionsTargetConnected(target) {
    if (this.ident) {
      const actions = Object.getOwnPropertyNames(this.ident.prototype)

      target.innerText = actions
    }
  }

  get ident() {
    return application.router.modulesByIdentifier.get(this.identValue).controllerConstructor
  }

}
