module Peerwatch
  module DashboardHelper
    STATE_BADGES = {
      "up" => [ "text-bg-success", "up" ],
      "maintenance" => [ "text-bg-info", "maintenance" ],
      "down" => [ "text-bg-danger", "down" ],
      "none" => [ "text-bg-secondary", "no data" ]
    }.freeze

    def peerwatch_state_badge(state)
      return "—" if state == "self"

      render "peerwatch/dashboard/state_badge", state: state
    end

    def peerwatch_uptime(value)
      value.nil? ? "—" : format("%.2f%%", value)
    end

    # The admin pages show times in the host's zone for this request
    # (Time.zone, which a host that sets a per-user zone has already set), the
    # zone the maintenance form reads and writes. Alerts and the rake task keep
    # UTC: their readers are in other apps and other zones.
    def peerwatch_time(time)
      time ? time.in_time_zone.strftime("%Y-%m-%d %H:%M %Z") : "—"
    end
  end
end
