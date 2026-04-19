class Gradlezilla < Formula
  desc "Zero-config, highly-optimized Dockerfiles for Android projects"
  homepage "https://github.com/kaijutools/gradlezilla"
  url "https://github.com/kaijutools/gradlezilla/releases/download/v1.0.0-alpha/gradlezilla.zip"
  sha256 "paste_your_shasum_here" # e.g., "a1b2c3d4e5f6..."
  license "MIT"

  # Enforce that the user has Java installed to run your CLI
  depends_on "openjdk@21"

  def install
    # Remove Windows batch files so they don't clutter macOS/Linux systems
    rm(Dir["bin/*.bat"])

    # Move the jar and bash scripts into Homebrew's protected library folder
    libexec.install Dir["*"]

    # Create a symlink from the Homebrew bin directory to your bash script
    bin.install_symlink libexec/"bin/gradlezilla"
  end

  test do
    # This runs when someone types `brew test gradlezilla`
    system "#{bin}/gradlezilla", "--help"
  end
end
