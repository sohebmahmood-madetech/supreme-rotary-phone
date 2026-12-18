import { Controller } from "@hotwired/stimulus"
import { Chart, registerables } from "chart.js"
import axios from "axios"

Chart.register(...registerables)

const PALETTE = ["#4f46e5", "#0891b2", "#16a34a", "#ca8a04", "#dc2626", "#9333ea", "#db2777", "#0d9488", "#ea580c", "#64748b"]

// Usage: <canvas data-controller="chart" data-chart-url-value="/api/v1/stats.json"
//                data-chart-key-value="genres" data-chart-type-value="doughnut"></canvas>
export default class extends Controller {
  static values = { url: String, key: String, type: { type: String, default: "bar" }, label: String }

  async connect() {
    const { data } = await axios.get(this.urlValue, { headers: { Accept: "application/json" } })
    const series = data[this.keyValue]
    const multiColour = ["doughnut", "pie", "polarArea"].includes(this.typeValue)

    this.chart = new Chart(this.element, {
      type: this.typeValue,
      data: {
        labels: series.labels,
        datasets: [{
          label: this.labelValue || this.keyValue,
          data: series.data,
          backgroundColor: multiColour ? PALETTE : PALETTE[0],
          borderColor: this.typeValue === "line" ? PALETTE[0] : undefined,
          tension: 0.3
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { display: multiColour, position: "bottom" } },
        scales: multiColour ? {} : { y: { beginAtZero: true, ticks: { precision: 0 } } }
      }
    })
  }

  disconnect() {
    this.chart?.destroy()
  }
}
