import { Controller } from '@hotwired/stimulus'
import Prism from 'prismjs'
import markup from 'prismjs/languages/markup.js'
import javascript from 'prismjs/languages/javascript.js'
import scss from 'prismjs/languages/scss.js'

Prism.languageRegistry.add(markup, javascript, scss)
Prism.hooks.add('wrap', env => {
  env.classes = env.classes.map(c => c === 'token' ? 'pl-token' : 'pl-' + c)
})

export default class extends Controller {
  static targets = ['source', 'code', 'copyButton']
  static values = {
    language: { type: String, default: 'html' }
  }

  connect() {
    this.rawSource = this.sourceTarget.textContent.replace(/^\n+|\s+$/g, '')
    const language = this.languageValue === 'erb' ? 'html' : this.languageValue
    this.sourceTarget.innerHTML = Prism.highlight(this.rawSource, language)
  }

  async copy() {
    try {
      if (navigator.clipboard?.writeText) {
        await navigator.clipboard.writeText(this.rawSource)
      } else {
        this.legacyCopy()
      }
    } catch {
      this.legacyCopy()
    }
    this.copyButtonTarget.textContent = '已复制'
    setTimeout(() => { this.copyButtonTarget.textContent = '复制' }, 1500)
  }

  legacyCopy() {
    const input = document.createElement('textarea')
    input.value = this.rawSource
    input.style.position = 'fixed'
    input.style.opacity = '0'
    document.body.appendChild(input)
    input.select()
    document.execCommand('copy')
    input.remove()
  }

  toggleLong(event) {
    const collapsed = this.codeTarget.classList.toggle('is-collapsed')
    event.currentTarget.setAttribute('aria-pressed', String(collapsed))
    event.currentTarget.textContent = collapsed ? '展开代码' : '折叠长代码'
  }

  toggleWrap(event) {
    const wrapped = this.codeTarget.classList.toggle('is-wrapped')
    event.currentTarget.setAttribute('aria-pressed', String(wrapped))
  }
}
