class NotecraftGlow < Formula
  desc "NoteCraft (OpenGL/Glow backend) - Open-source OneNote recreation in pure Rust"
  homepage "https://github.com"
  version "0.0.42"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://<tu-usuario>.github.io/CraftRepo/releases/notecraft-#{version}-macos-x86_64-glow.tar.gz"
      sha256 "REEMPLAZAR_CON_SHA256_X86_64"
    elsif Hardware::CPU.arm?
      url "https://<tu-usuario>.github.io/CraftRepo/releases/notecraft-#{version}-macos-aarch64-glow.tar.gz"
      sha256 "REEMPLAZAR_CON_SHA256_AARCH64"
    end
  end

  def install
    bin.install "notecraft" => "notecraft-glow"
  end

  test do
    system "#{bin}/notecraft-glow", "--version"
  end
end
