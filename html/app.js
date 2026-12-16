const hud = document.getElementById('hud')

function el(className, text) {
  const node = document.createElement('div')
  node.className = className
  if (text !== undefined) node.textContent = text
  return node
}

function stat(label, value, low) {
  const box = el(value <= low ? 'stat low' : 'stat')
  const head = el('head')
  head.append(el('', label), el('', `${value}%`))
  const track = el('track'), fill = el('fill')
  fill.style.width = `${value}%`
  track.append(fill)
  box.append(head, track)
  return box
}

window.addEventListener('message', ({ data }) => {
  hud.hidden = !data.visible
  if (!data.visible) return
  const t = data.labels
  hud.replaceChildren(
    stat(t.health, data.health, data.low),
    ...(data.armour > 0 ? [stat(t.armour, data.armour, data.low)] : []),
    stat(t.hunger, data.hunger, data.low),
    stat(t.thirst, data.thirst, data.low))
})
