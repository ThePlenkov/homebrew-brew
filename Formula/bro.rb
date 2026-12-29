class Bro < Formula
  desc "Agent's sidekick — CLI carrying agent-workflow mechanics"
  homepage "https://github.com/ThePlenkov/bro"
  url "https://registry.npmjs.org/@broject/bro/-/bro-0.3.4.tgz"
  sha256 "62d6293d907cde547712fd13d495ea1ecc19d234e5fee0b85dcfd3110e825dc4"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    (bin/"bro").write_env_script libexec/"bin/bro", PATH: "#{Formula["node"].opt_bin}:$PATH"
    chmod 0755, bin/"bro"
  end

  def caveats
    <<~EOS
      bro drives bd (beads), git, and gh as child processes:
        brew install bd        # or: https://github.com/gastownhall/beads
        brew install gh && gh auth login
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bro --version")
  end
end
