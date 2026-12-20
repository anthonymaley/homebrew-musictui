class Musictui < Formula
  desc "Apple Music TUI + CLI: multi-room AirPlay, radio, library, venue EQ"
  homepage "https://musictui.com"
  url "https://github.com/anthonymaley/MusicTUI/archive/refs/tags/v3.30.0.tar.gz"
  sha256 "36915ccdb68fc0cc4c650d3686c34fc2b2506bbe4dc7b4bacbe380dfcf24843e"
  license "MIT"
  head "https://github.com/anthonymaley/MusicTUI.git", branch: "main"

  bottle do
    root_url "https://github.com/anthonymaley/MusicTUI/releases/download/v3.30.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "93f032c5b85ba922cfbff3ef49c9fc472cf18afbb04b5de3799bd55060f7a77c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9a2420854877a1a6ede6b9d39478225a143bfa3c8bb476403b642e290861ed6a"
  end

  depends_on "chafa"
  depends_on macos: :sonoma

  def install
    cd "tools/music" do
      system "swift", "build", "--disable-sandbox", "-c", "release"
      bin.install ".build/release/music"
    end
  end

  def caveats
    <<~EOS
      musictui drives Apple's Music app via AppleScript; macOS asks for
      automation permission on first use.

      The binary is `music`: `music` for the TUI, `music --help` for the CLI.
      Playback, speakers, your library and playlist basics need no setup.
      Catalog search needs a MusicKit key: `music auth setup`.
      Adding to your library, Discover, recommendations and history also
      need a user token: `music auth`. Check with `music auth status`.
    EOS
  end

  test do
    assert_match "3.30.0", shell_output("#{bin}/music --version")
  end
end
