cask "skillsmate" do
  version "0.5.1"
  sha256 "9816818bc9b5378f35d3edcc0d3f1588e7bbfe1f60878cf8a5e8e307a46215e5"

  url "https://github.com/homielab/skillsmate/releases/download/v#{version}/SkillsMate_#{version}_universal.dmg"
  name "SkillsMate"
  desc "Manage skills.sh skills for coding agents"
  homepage "https://github.com/homielab/skillsmate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SkillsMate.app"

  zap trash: [
    "~/Library/Application Support/SkillsMate",
    "~/Library/Saved Application State/com.homielab.SkillsMate.savedState",
  ]
end
