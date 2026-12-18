import { Controller } from "@hotwired/stimulus"
import dayjs from "dayjs"
import relativeTime from "dayjs/plugin/relativeTime"

dayjs.extend(relativeTime)

// <time data-controller="relative-time" datetime="2024-01-01T00:00:00Z">
export default class extends Controller {
  connect() {
    const when = dayjs(this.element.getAttribute("datetime"))
    this.element.title = when.format("D MMM YYYY, HH:mm")
    this.element.textContent = when.fromNow()
  }
}
