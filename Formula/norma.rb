class Norma < Formula
  desc "One task loop, one verification gate, one skill library for every coding agent"
  homepage "https://github.com/jcarlosrodicio/norma"
  url "https://github.com/jcarlosrodicio/norma/archive/refs/tags/0.32.0.tar.gz"
  sha256 "1aa3576b55f73ba887bfa1874626dde5b72d796ff52ab8c0a8753d51b9eae64a"
  license "MIT"
  head "https://github.com/jcarlosrodicio/norma.git", branch: "master"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    libexec.install Dir["*"]
    # Through opt_libexec, not libexec: `norma start` writes its own home into the
    # AGENTS.md of a new project, and the Cellar path dies with the next upgrade.
    bin.write_exec_script opt_libexec/"bin/norma"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/norma version")
    assert_equal opt_libexec.to_s, shell_output("#{bin}/norma home").strip

    system "git", "init", "-q", "-b", "master"
    (testpath/"package.json").write "{}"
    system bin/"norma", "install", "--profile", "node"
    assert_path_exists testpath/"scripts/harness/verify"
    assert_path_exists testpath/".agents/skills/run-task/SKILL.md"
  end
end
