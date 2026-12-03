RSpec.describe Peerwatch::DashboardHelper, type: :helper do
  let(:time) { Time.utc(2026, 1, 5, 3, 12) }

  describe "#peerwatch_time" do
    it "shows the time in the zone the host set for this request" do
      Time.use_zone("Australia/Melbourne") do
        expect(helper.peerwatch_time(time)).to eq("2026-01-05 14:12 AEDT")
      end
    end

    it "shows the application's default zone when the host set none" do
      expect(Time.zone.name).to eq(Rails.application.config.time_zone)
      expect(helper.peerwatch_time(time)).to eq(time.in_time_zone(Rails.application.config.time_zone).strftime("%Y-%m-%d %H:%M %Z"))
      expect(helper.peerwatch_time(time)).to eq("2026-01-05 03:12 UTC")
    end

    it "shows a dash for no time" do
      expect(helper.peerwatch_time(nil)).to eq("—")
    end
  end
end
