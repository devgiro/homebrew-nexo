cask "nexo" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "0d2cfa442eb9f1ce7667dee7df6bbd9e2a0d0fb5aee8f32422debc4f69b89644",
         intel: "18f36a95fc230991258204c960ca29b2f7f71e480fa2039d7f244efd7d97140b"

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
