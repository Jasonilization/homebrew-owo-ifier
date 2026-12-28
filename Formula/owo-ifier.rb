class OwoIfier < Formula
  include Language::Python::Virtualenv
  desc "Owo-ifies your typing, system-wide — menu bar tray app"
  homepage "https://github.com/Jasonilization/owo-ifier"
  url "https://github.com/Jasonilization/owo-ifier/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "a25f9f403db5f77b0c554466f992cee62e7c42d6ac8a4c79358eee82d8126e96"
  license "MIT"

  depends_on "python@3.13"

  def install
    (libexec/"lib").install Dir["*"]
    # deps install on first launch (user context) — brew's build sandbox
    # blocks network, so pip can't run during install. same story as the
    # dmg / run.command paths: one-time bootstrap, zero persistence.
    py = Formula["python@3.13"].opt_bin/"python3.13"
    (bin/"owo-ifier").write <<~EOS
      #!/bin/bash
      RES="#{libexec}/lib"
      VENV="$HOME/Library/Application Support/owo-ifier/venv"
      PY="$VENV/bin/python"
      if [ ! -x "$PY" ]; then
        mkdir -p "$(dirname "$VENV")"
        "#{py}" -m venv "$VENV"
        "$PY" -m pip install -q --disable-pip-version-check -r "$RES/requirements.txt"
      fi
      exec "$PY" "$RES/owo_tray.py" "$@"
    EOS
  end

  test do
    assert_match "hewwo wowwd", shell_output("#{bin}/owo-ifier --demo \"hello world\"")
  end
end
