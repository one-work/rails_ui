import { Controller } from '@hotwired/stimulus'
import Prism from 'prismjs'
import markup from 'prismjs/languages/markup.js'

Prism.languageRegistry.add(markup)
Prism.hooks.add('wrap', env => {
  env.classes = env.classes.map(c => c === 'token' ? 'pl-token' : 'pl-' + c)
})

export default class extends Controller {
  static targets = ['source', 'preview', 'example']
  static values = {
    content: String
  }

  connect() {
    const source = this.exampleTarget.textContent.trim()
    this.previewTarget.innerHTML = source
    this.sourceTarget.innerHTML = Prism.highlight(source, 'html')
  }

}
