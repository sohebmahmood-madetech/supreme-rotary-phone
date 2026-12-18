import { Controller } from "@hotwired/stimulus"
import axios from "axios"
import { debounce, escape } from "lodash-es"
import dayjs from "dayjs"

export default class extends Controller {
  static targets = ["input", "results", "status"]
  static values = { url: String }

  initialize() {
    this.search = debounce(this.search.bind(this), 250)
  }

  async search() {
    const query = this.inputTarget.value.trim()
    if (query.length < 2) {
      this.resultsTarget.innerHTML = ""
      this.statusTarget.textContent = ""
      return
    }

    this.abort?.abort()
    this.abort = new AbortController()

    try {
      const { data } = await axios.get(this.urlValue, { params: { query }, signal: this.abort.signal })
      this.statusTarget.textContent = `${data.meta.count} result${data.meta.count === 1 ? "" : "s"}`
      this.resultsTarget.innerHTML = data.books.map((book) => this.row(book)).join("")
    } catch (error) {
      if (!axios.isCancel(error)) this.statusTarget.textContent = "Search failed"
    }
  }

  row(book) {
    const year = book.published_on ? dayjs(book.published_on).format("YYYY") : "n/a"
    const rating = book.average_rating ? `★ ${book.average_rating}` : "No reviews"
    return `
      <li class="py-2">
        <a href="${escape(book.url)}" class="flex justify-between hover:bg-indigo-50 rounded px-2 py-1">
          <span><strong>${escape(book.title)}</strong> <span class="text-slate-500">by ${escape(book.author)} (${year})</span></span>
          <span class="text-sm text-amber-600">${rating}</span>
        </a>
      </li>`
  }
}
