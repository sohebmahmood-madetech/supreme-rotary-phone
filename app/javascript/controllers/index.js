import { application } from "./application"

import ChartController from "./chart_controller"
import ConfirmController from "./confirm_controller"
import LiveSearchController from "./live_search_controller"
import RelativeTimeController from "./relative_time_controller"
import TomSelectController from "./tom_select_controller"

application.register("chart", ChartController)
application.register("confirm", ConfirmController)
application.register("live-search", LiveSearchController)
application.register("relative-time", RelativeTimeController)
application.register("tom-select", TomSelectController)
