cask "tandemclick" do
  version "1.1.28"
  sha256 :no_check

  url "https://tandemclick.com/downloads/ShadowCursor-macOS.dmg"
  name "TandemClick"
  desc "Own cursor, keyboard and clipboard for AI agents in background windows"
  homepage "https://tandemclick.com/"

  livecheck do
    url "https://tandemclick.com/updates/macos.txt"
    strategy :page_match do |page|
      payload = page.strip.split(".").first.tr("-_", "+/").unpack1("m")
      JSON.parse(payload)["version"]
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ShadowCursor.app"

  caveats <<~EOS
    Open TandemClick once to allow Accessibility and Screen Recording
    and to connect your AI client. 7 days free, then a subscription:
      https://tandemclick.com/#pricing
  EOS
end
