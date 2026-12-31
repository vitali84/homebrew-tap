class Pdf2csvTables < Formula
  desc "Fast, lightweight, standalone Rust CLI for extracting tables from PDFs and images into CSVs"
  homepage "https://github.com/vitali84/pdf-to-csv-table-extractor-rust"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vitali84/pdf-to-csv-table-extractor-rust/releases/download/v0.2.2/pdf2csv-tables-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "3f2c86a9611293af586cd4d1b5be0debbd1ce76367a9dce34455b8630e605b9a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vitali84/pdf-to-csv-table-extractor-rust/releases/download/v0.2.2/pdf2csv-tables-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0b84d4b6e59401477c6e4b3863789e0410245af58d6d054d7e17d61275c1e96"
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
