class Passage < Formula
  desc "Fork of password-store that uses age instead of GnuPG"
  homepage "https://github.com/FiloSottile/passage"
  url "https://github.com/FiloSottile/passage/archive/refs/tags/1.7.4a2.tar.gz"
  version "1.7.4a2"
  sha256 "d4bd97be2eda4249b31c2042707ef70ba50385f6fb7791598f51be794168ee2c"
  license "GPL-2.0-or-later"
  head "https://github.com/FiloSottile/passage.git", branch: "main"

  # Upstream has only tagged alpha releases so far, so accept those too.
  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+(?:a\d+)?)$/i)
  end

  depends_on "age"
  depends_on "qrencode"
  depends_on "tree"

  on_macos do
    depends_on "gnu-getopt"
  end

  def install
    system "make", "PREFIX=#{prefix}", "WITH_ALLCOMP=yes", "BASHCOMPDIR=#{bash_completion}",
                   "ZSHCOMPDIR=#{zsh_completion}", "FISHCOMPDIR=#{fish_completion}", "install"
    inreplace bin/"passage",
              /^SYSTEM_EXTENSION_DIR=.*$/,
              "SYSTEM_EXTENSION_DIR=\"#{HOMEBREW_PREFIX}/lib/passage/extensions\""

    # Upstream locates GNU getopt at runtime via `brew --prefix`, which fails
    # when gnu-getopt is not installed or `brew` is not on PATH.
    if OS.mac?
      inreplace lib/"passage/platform.sh",
                /^GETOPT=.*$/,
                "GETOPT=\"#{formula_opt_bin("gnu-getopt")}/getopt\""
    end
  end

  test do
    (testpath/".passage").mkpath
    system formula_opt_bin("age")/"age-keygen", "-o", testpath/".passage/identities"

    pipe_output("#{bin}/passage insert --multiline Email/test", "s3cret\n", 0)
    assert_path_exists testpath/".passage/store/Email/test.age"
    assert_equal "s3cret", shell_output("#{bin}/passage show Email/test").chomp
    assert_match "Email", shell_output("#{bin}/passage ls")
  end
end
