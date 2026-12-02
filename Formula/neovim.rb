class Neovim < Formula
  desc "Ambitious Vim-fork focused on extensibility and agility"
  homepage "https://github.com/neovim/neovim"
  license "Apache-2.0"
  version "0.12.7"
  sha256 "465d836c7a5bf950f026c4f2debc4764f5699a26e56f431da098bcbbfeab2c70"
  url "https://github.com/neovim/neovim/releases/download/v#{version}/nvim-macos-arm64.tar.gz"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["bin/*"]
    lib.install Dir["lib/*"]   if Dir.exist?("lib")
    share.install Dir["share/*"] if Dir.exist?("share")
  end

end
