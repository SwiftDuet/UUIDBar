import { UUIDWindow } from "./UUIDWindow.js"

// The UUID's 36 characters on two lines of the matrix, 18 wide: the first three groups, and the last two.
function lines(uuid) {
  return `${uuid.slice(0, 18)}\n${uuid.slice(19)}`
}

// The design system's confirmation half-period: two blinks of it say that something finished.
const halfPeriod = parseFloat(getComputedStyle(document.documentElement).getPropertyValue("--timing-confirm")) || 120

// Lights a key's LED in a colour a number of times, each for two half-periods, or one when it blinks again.
function blink(key, colour, times = 1) {
  clearTimeout(key.blinkTimer)
  const lit = times === 1 ? 2 * halfPeriod : halfPeriod
  let left = times
  const step = () => {
    key.setAttribute("led", colour)
    key.blinkTimer = setTimeout(() => {
      key.setAttribute("led", "off")
      left -= 1
      if (left > 0) {
        key.blinkTimer = setTimeout(step, halfPeriod)
      }
    }, lit)
  }
  step()
}

const matrix = document.getElementById("uuid")
const generate = document.getElementById("generate")
const copy = document.getElementById("copy")

// The green LED blinks for each new UUID, but not for the one the page starts with.
let isFirst = true
UUIDWindow.listen("uuid", uuid => {
  matrix.setAttribute("text", lines(uuid))
  matrix.setAttribute("aria-label", uuid)
  if (!isFirst) {
    blink(generate, "green")
  }
  isFirst = false
})
generate.addEventListener("press", () => UUIDWindow.generate())
copy.addEventListener("press", async () => {
  await UUIDWindow.copy()
  blink(copy, "blue", 2)
})
