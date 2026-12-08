class Otaripper < Formula
  desc "Ultra-fast partition extractor for Android OTA files (Local & HTTP URL Streaming)"
  homepage "https://github.com/syedinsaf/otaripper"
  version "3.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/syedinsaf/otaripper/releases/download/v#{version}/otaripper-#{version}-macos-arm64.tar.gz"
      sha256 "70fe2a9d1b933ddcfa49867b094d4c36b1ef6e65271832bfefcd70cc7688acd7"
    end

    on_intel do
      url "https://github.com/syedinsaf/otaripper/releases/download/v#{version}/otaripper-#{version}-macos-x86_64.tar.gz"
      sha256 "c90f2b64f40aed1fd0776f47da8b6dc7cb2ca52845a02efd8dacf57618c59022"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/syedinsaf/otaripper/releases/download/v#{version}/otaripper-#{version}-linux-arm64.tar.gz"
      sha256 "3e09952bca708c14eed123843b7f34a751051e398f0edde11597fdb95cfd0361"
    end

    on_intel do
      url "https://github.com/syedinsaf/otaripper/releases/download/v#{version}/otaripper-#{version}-linux-static-x86_64.tar.gz"
      sha256 "7704d6f07f33c60016d736665b41ec6742618169cb16221a6b5d10a308eed7ce"
    end
  end

  def install
    bin.install "otaripper"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/otaripper --version")
  end
end
