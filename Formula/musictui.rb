class Musictui < Formula
  desc "Apple Music TUI + CLI: multi-room AirPlay, radio, library, venue EQ"
  homepage "https://musictui.com"
  url "https://github.com/anthonymaley/MusicTUI/archive/refs/tags/v3.31.0.tar.gz"
  sha256 "ada3e80b349a1d865f9ef5efd2b90cc6324e38827908668f2b76d0abbd4da124"
  license "MIT"
  head "https://github.com/anthonymaley/MusicTUI.git", branch: "main"

  bottle do
    root_url "https://github.com/anthonymaley/MusicTUI/releases/download/v3.31.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "d007cba6af53aaa0fd727efc0ee5c62adea0a87ed532843cf3096cfdc9775121"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f9e442957acb7a639a7a625e1fa39b9a6f6b63ef0a06ce6b5e2f8dfc75c60795"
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
    assert_match "3.31.0", shell_output("#{bin}/music --version")
  end
end
