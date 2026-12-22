cask "skillsmate" do
  version "0.6.0"
  sha256 "2bc9dff2cd3f546602e5ae88f785bc158a7b93ac84a1fc7bd95443c7b81caee4"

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
