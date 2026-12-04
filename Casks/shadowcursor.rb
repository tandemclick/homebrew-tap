cask "shadowcursor" do
  version "1.1.17"
  sha256 :no_check

  url "https://shadowcursor.com/downloads/ShadowCursor-macOS.dmg"
  name "ShadowCursor"
  desc "Own cursor, keyboard and clipboard for AI agents in background windows"
  homepage "https://shadowcursor.com/"

  livecheck do
    url "https://shadowcursor.com/updates/macos.txt"
    strategy :page_match do |page|
      payload = page.strip.split(".").first.tr("-_", "+/").unpack1("m")
      JSON.parse(payload)["version"]
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ShadowCursor.app"

  caveats <<~EOS
    Open ShadowCursor once to allow Accessibility and Screen Recording
    and to connect your AI client. 7 days free, then a subscription:
      https://shadowcursor.com/#pricing
  EOS
end
