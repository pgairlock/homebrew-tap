# Written by .github/workflows/update-formula.yml from the release's checksums.txt. Do not edit.
class Pgairlock < Formula
  desc "Rehearse Postgres migrations on a lab clone and produce a Change Proof"
  homepage "https://github.com/pgairlock/pgairlock"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.3.0/pgairlock_0.3.0_darwin_arm64.tar.gz"
      sha256 "ee79c2666eef1a66cce65e8b0ee9b08d902a0ad840846dc62e2f743482c53d2d"
    end
    on_intel do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.3.0/pgairlock_0.3.0_darwin_amd64.tar.gz"
      sha256 "81ebf62c8f5c7487860bde6f5fcf86bc904cd1613069beb456099b3f54d30424"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.3.0/pgairlock_0.3.0_linux_arm64.tar.gz"
      sha256 "72607e46506614a27303f8b972004896c8fddd5a65853b6c2305283de4b34d54"
    end
    on_intel do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.3.0/pgairlock_0.3.0_linux_amd64.tar.gz"
      sha256 "1545e030728c1694628acf41a21648d315b39d14be18e3f5dc10a26df1de06ab"
    end
  end

  def install
    bin.install "pgairlock"
  end

  test do
    assert_equal "pgairlock #{version}", shell_output("#{bin}/pgairlock version").strip
  end
end
