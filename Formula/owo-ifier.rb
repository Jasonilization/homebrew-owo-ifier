class OwoIfier < Formula
  include Language::Python::Virtualenv
  desc "Owo-ifies your typing, system-wide — menu bar tray app"
  homepage "https://github.com/Jasonilization/owo-ifier"
  url "https://github.com/Jasonilization/owo-ifier/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "a25f9f403db5f77b0c554466f992cee62e7c42d6ac8a4c79358eee82d8126e96"
  license "MIT"

  depends_on "python@3.13"

  def install
    venv = virtualenv_create(libexec/"venv", "python3.13")
    (libexec/"lib").install Dir["*"]
    Dir.chdir(libexec/"lib") do
      system libexec/"venv"/"bin/pip", "install", "-r", "requirements.txt"
    end
    (bin/"owo-ifier").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/venv/bin/python" "#{libexec}/lib/owo_tray.py" "$@"
    EOS
  end

  test do
    assert_match "hewwo wowwd", shell_output("#{bin}/owo-ifier --demo \"hello world\"")
  end
end
