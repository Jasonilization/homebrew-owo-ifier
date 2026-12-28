class Owoifier < Formula
  desc "Owo-ifies your typing, system-wide — menu bar tray app"
  homepage "https://github.com/Jasonilization/owo-ifier"
  url "https://github.com/Jasonilization/owo-ifier/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "428976a63fa85bb00bc7c6f5057439f1b253f593ddc92719d0a4da348452fbb9"
  license "MIT"

  depends_on "python@3.13"

  def install
    venv = virtualenv_create(libexec/"venv", "python3.13")
    system libexec/"venv"/"bin/pip", "install", "-r", "requirements.txt"
    (libexec/"lib").install Dir["*"] - [libexec/"lib/venv"]
    (bin/"owo-ifier").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/lib/owo_tray.py" "$@"
    EOS
  end

  test do
    assert_match "hewwo wowwd", shell_output("#{bin}/owo-ifier --demo \"hello world\"")
  end
end
