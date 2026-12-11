class Kuvertdruck < Formula
  desc "Druckt Internetmarken der Deutschen Post direkt auf Kuverts"
  homepage "https://github.com/Fluch-IT-Consulting/kuvertdruck"
  url "https://github.com/Fluch-IT-Consulting/kuvertdruck/releases/download/v0.1.0/kuvertdruck-0.1.0.zip"
  sha256 "99f6d0533c94dc82c707ae0ec9a0647d2499c92d27dc79f0c20577da43ab1fa8"
  license "Apache-2.0"

  # Bewusst kein depends_on "openjdk": Bottles davon führt Homebrew nur für
  # Apple Silicon ab macOS 15. Auf Intel-Macs und auf macOS 14 begänne es, das
  # JDK aus dem Quelltext zu bauen; ein Satz in den caveats ist die bessere
  # Fehlermeldung. Begründung wie beim rechnungsgenerator.

  def install
    # Das Archiv ist eine fertige Gradle-Distribution: bin/, lib/ und daneben
    # LICENSE und NOTICE.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kuvertdruck"
  end

  def caveats
    <<~EOS
      Kuvertdruck braucht ein JDK 21 oder neuer, über JAVA_HOME oder im PATH.
      Ein vorhandenes genügt; sonst
        brew install openjdk
      Auf Intel-Macs und auf macOS 14 baut Homebrew openjdk aus dem
      Quelltext – dort ist ein fertiges JDK, etwa von Temurin, der
      schnellere Weg.

      Gedruckt wird über CUPS (lp): unter macOS vorhanden, unter Linux das
      Paket cups.
    EOS
  end

  test do
    assert_match "kuvertdruck #{version}", shell_output("#{bin}/kuvertdruck --version")

    # Ohne Unterkommando zeigt das Programm die Hilfe und endet mit 1.
    assert_match "Usage: kuvertdruck", shell_output("#{bin}/kuvertdruck 2>&1", 1)
  end
end
