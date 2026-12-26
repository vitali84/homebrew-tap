class Pdf2csvTables < Formula
  desc "Fast, lightweight, standalone Rust CLI for extracting tables from PDFs and images into CSVs"
  homepage "https://github.com/vitali84/pdf-to-csv-table-extractor-rust"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vitali84/pdf-to-csv-table-extractor-rust/releases/download/v0.1.0/pdf2csv-tables-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "67369b562529e498ac8ef09d7fd58ed2550cdd55ef5d809d7c1b8f9fbf98287e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vitali84/pdf-to-csv-table-extractor-rust/releases/download/v0.1.0/pdf2csv-tables-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d470ee186a0edf4876994095fd182cbc8354d0654aa5f1b1688a3e42d8455f7b"
    end
  end

  def install
    bin.install "pdf2csv-tables"
    doc.install "README.md", "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdf2csv-tables --version")
  end
end
