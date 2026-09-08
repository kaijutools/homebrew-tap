class Gradlezilla < Formula
  desc "Zero-config, highly-optimized Dockerfiles for Android projects"
  homepage "https://github.com/kaijutools/gradlezilla"
  url "https://github.com/kaijutools/gradlezilla/releases/download/v1.1.0/gradlezilla.zip"
  sha256 "591e4e9172b2aa2ec0f314bf3efc843458250d5029d54ba4239d1d81348cd19e"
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
