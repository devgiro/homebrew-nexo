cask "nexo" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "164d403ea4830c21d7c2c02ac0704548b1e12d78f927f8d733f953ab71678afe",
         intel: "d4c4adeba79258e665d16a46fc15d20cce4d53eed90c7df3bc22843dd5c62a16"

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
