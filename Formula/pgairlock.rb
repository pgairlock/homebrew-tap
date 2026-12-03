# Written by .github/workflows/update-formula.yml from the release's checksums.txt. Do not edit.
class Pgairlock < Formula
  desc "Rehearse Postgres migrations on a lab clone and produce a Change Proof"
  homepage "https://github.com/pgairlock/pgairlock"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.2.0/pgairlock_0.2.0_darwin_arm64.tar.gz"
      sha256 "a70cc9e422a94ac00c11fc29361b58ed8cfca00170867d36fc34bdce8f70161a"
    end
    on_intel do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.2.0/pgairlock_0.2.0_darwin_amd64.tar.gz"
      sha256 "2b0252d4598ac1fd25774411bf5aed4624c9fb8ad032cbeee6309292b551a138"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.2.0/pgairlock_0.2.0_linux_arm64.tar.gz"
      sha256 "e07a5dbac2ea4cad94632208516fb5331843a9867b57ee29cb3af8ce0ec44a17"
    end
    on_intel do
      url "https://github.com/pgairlock/pgairlock/releases/download/v0.2.0/pgairlock_0.2.0_linux_amd64.tar.gz"
      sha256 "7a43704d74776676b92aa7e3238e087a3e0b240d53aadbb7663e7e7644a478d5"
    end
  end

  def install
    bin.install "pgairlock"
  end

  test do
    assert_equal "pgairlock #{version}", shell_output("#{bin}/pgairlock version").strip
  end
end
