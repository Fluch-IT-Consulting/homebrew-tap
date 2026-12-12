class Kuvertdruck < Formula
  desc "Druckt Internetmarken der Deutschen Post direkt auf Kuverts"
  homepage "https://github.com/Fluch-IT-Consulting/kuvertdruck"
  url "https://github.com/Fluch-IT-Consulting/kuvertdruck/releases/download/v0.2.0/kuvertdruck-0.2.0.zip"
  sha256 "fd34dbb8c705dee5e1b8b1f738db3cf9c418c74bfc5dbac633499a0e0f6b1a9c"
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
