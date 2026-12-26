cask "nexo" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "dd129f2c8ded8ce9912cfe585980ada2a457a57183af4ced102a9537bb0d6590",
         intel: "a109e27e92f043364600af7cde1b97bee58070b5181823a5b6b8865858512263"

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
