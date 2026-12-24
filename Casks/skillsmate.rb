cask "skillsmate" do
  version "0.7.0"
  sha256 "ac8fe0185e5c5d30ddc1a4a81f3a5ae463c19ceed0f8b9c19becccde1ec937d4"

  url "https://github.com/homielab/skillsmate/releases/download/v#{version}/SkillsMate_#{version}_universal.dmg"
  name "SkillsMate"
  desc "Manage skills.sh skills for coding agents"
  homepage "https://github.com/homielab/skillsmate"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "SkillsMate.app"

  zap trash: [
    "~/Library/Application Support/SkillsMate",
    "~/Library/Saved Application State/com.homielab.SkillsMate.savedState",
  ]
end
