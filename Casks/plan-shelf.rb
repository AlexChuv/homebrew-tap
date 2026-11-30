cask "plan-shelf" do
  version "0.1.10"
  sha256 "204ee79850c8364319261f38bfa2df08ffd33ae446d95ed4df8fa2baec8264a5"

  url "https://github.com/AlexChuv/plan-shelf-releases/releases/download/v#{version}/Plan-Shelf-#{version}.zip"
  name "Plan Shelf"
  desc "Floating task list that keeps your plan next to your AI agents"
  homepage "https://github.com/AlexChuv/plan-shelf-releases"

  # The app updates itself, so `brew upgrade` leaves it alone.
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Plan Shelf.app"

  zap trash: [
    "~/Library/Application Support/Plan Shelf",
    "~/Library/Preferences/dev.planshelf.PlanShelf.plist",
  ]
end
