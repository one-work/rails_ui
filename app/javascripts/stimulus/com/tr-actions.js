import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['td']
  static values = {
    action: { type: String, default: 'template_tr_action' },
    link: { type: String, default: 'template_tr_link' },
    data: Array
  }

  connect() {
    const templateAction = document.getElementById(this.actionValue)
    const templateLink = document.getElementById(this.linkValue)
    let td, tdChildren
    if (this.hasTdTarget) {
      td = this.tdTarget
      tdChildren = Array.from(td.children)
    } else {
      td = document.createElement('td')
      tdChildren = []
    }
    const positions = this.dataValue.map(item => item.position)

    Array.from(new Set(positions)).forEach(position => {
      const div = document.createElement('div')
      div.dataset.showTarget = 'item'
      div.classList.add('visibility-hidden', 'flex-buttons')

      this.dataValue.filter(i => i.position === position).forEach(item => {
        if (item.action) {
          const fragment = templateAction.content.cloneNode(true)
          const form = fragment.querySelector('form')
          form.action = item.action

          if (item.method) {
            form.method = item.method
          }

          if (item.confirm) {
            form.dataset.turboConfirm = item.confirm
          }

          if (item.params) {
            Object.entries(item.params).forEach(([k, v]) => {
              if (v instanceof Object) {
                Object.entries(v).forEach(([sk, sv]) => {
                  this.#input(form, `${k}[${sk}]`, sv)
                })
              } else {
                this.#input(form, k, v)
              }
            })
          }

          const span = fragment.querySelector('span')
          if (item.label) {
            const button = fragment.querySelector('button')
            button.ariaLabel = item.label
            span.remove()
          } else {
            span.innerText = item.title
          }

          this.#setIcon(fragment, item)
          div.appendChild(fragment)
        } else {
          const fragment = templateLink.content.cloneNode(true)
          const a = fragment.querySelector('a')
          a.href = item.href

          if (item.target) {
            a.target = item.target
          }

          const span = fragment.querySelector('span')
          span.innerText = item.title

          this.#setIcon(fragment, item)
          div.appendChild(a)
        }
      })

      // 默认
      tdChildren.filter(i => i.dataset.position == position).forEach(item => {
        div.appendChild(item)
      })

      td.appendChild(div)
    })

    this.element.appendChild(td)
    this.element.removeAttribute('data-tr-actions-data-value')
  }

  #setIcon(fragment, item) {
    const use = fragment.querySelector('use')
    if (item.icon) {
      use.setAttribute('href', `${use.href.baseVal}#${item.icon}`)
      if (item.class) {
        use.parentNode.classList.add(item.class)
      }
    } else {
      use.parentNode.remove()
    }
  }

  #input(form, name, value) {
    const input = document.createElement('input')
    input.type = 'hidden'
    input.name = name
    input.value = value

    form.appendChild(input)
  }

}