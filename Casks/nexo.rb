cask "nexo" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "58cd3b9d99c9f3af2b44ccc771b51f0ea11e46d51ec1e6fe8b463fe2d6dbb553",
         intel: "f1492ed682bdf88de045b425eb6f91180b47c4a61327d85d76f1c93559568ef8"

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
