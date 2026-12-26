class Pdf2csvTables < Formula
  desc "Fast, lightweight, standalone Rust CLI for extracting tables from PDFs and images into CSVs"
  homepage "https://github.com/vitali84/pdf-to-csv-table-extractor-rust"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vitali84/pdf-to-csv-table-extractor-rust/releases/download/v0.2.0/pdf2csv-tables-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ee650eddd1c0f907bf83a8c89e96ba5b4df2b3c8f5e826b63f4690491048ebb4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vitali84/pdf-to-csv-table-extractor-rust/releases/download/v0.2.0/pdf2csv-tables-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa96fc61e00d2dbdca32301365ebf14a57e780722f94fd77c14568d82afb27fd"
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
