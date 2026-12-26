cask "nexo" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "03c87e7fd0f88a5bef2099b281b6f182ce18c45f861224c8edeb427f2f3a52bc",
         intel: "a7a70b6b5e440b2ebae463e8ebd0f43c2a3eacad0a8b95b62f61cd32b544f022"

  url "https://github.com/devgiro/homebrew-nexo/releases/download/v#{version}/Nexo-#{version}-#{arch}.zip"
  name "Nexo"
  desc "Projects, clients, tasks and e-mail of a small business, with AI agents"
  homepage "https://github.com/devgiro/homebrew-nexo"

  app "Nexo.app"

  uninstall quit: "dev.giro.nexo"

  caveats <<~EOS
    Nexo is not notarized by Apple, so macOS stops it the first time it opens.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
