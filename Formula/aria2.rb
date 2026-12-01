require "securerandom"

class Aria2 < Formula
  desc "Multi-protocol download utility with resumable transfers"
  homepage "https://github.com/lostars/aria2-static-build"
  license "GPL-2.0-or-later"
  version "1.37.0"
  release_url = "https://github.com/lostars/aria2-static-build/releases/download/v#{version}"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "#{release_url}/aria2-#{version}-macos-arm64.tar.gz"
      sha256 "906eb7dadea27e3cdaa48cccdfe860657e5fb025261f0b71d1787a68e065951b"
    end

    on_intel do
      url "#{release_url}/aria2-#{version}-macos-x64.tar.gz"
      sha256 "d506a13a2e2c7807a862e99d43c2b85b7aec405f0843ff07210e7c8f3640e3fe"
    end
  end

  on_linux do
    on_arm do
      url "#{release_url}/aria2-#{version}-linux-arm64.tar.gz"
      sha256 "98aa371facf3bbf99b40628f217eb3a63f006da102f9b4947d8d0a046bedfe27"
    end

    on_intel do
      url "#{release_url}/aria2-#{version}-linux-x64.tar.gz"
      sha256 "a5ee9066d271866b67d3c96875a494bb3e24bbdd9c4118debb8254ed4bca37e8"
    end
  end

  def install
    bin.install "bin/aria2c"
    prefix.install "COPYING"
    doc.install "licenses" if File.directory?("licenses")

    config = pkgetc/"aria2.conf"
    return if config.exist? || config.symlink?

    state = var/"aria2"
    File.open(buildpath/"aria2.conf", "wx", 0o600) do |file|
      file.write <<~CONF
        enable-rpc=true
        rpc-listen-all=false
        rpc-listen-port=6800
        rpc-secret=#{SecureRandom.hex(32)}
        dir=#{state}/downloads
        input-file=#{state}/aria2.session
        save-session=#{state}/aria2.session
        save-session-interval=60
        dht-file-path=#{state}/dht.dat
        dht-file-path6=#{state}/dht6.dat
        enable-color=false
        show-console-readout=false
        summary-interval=0
      CONF
    end
    pkgetc.install "aria2.conf"
  end

  post_install_steps do
    mkdir_p "aria2/downloads", base: :var
    mkdir_p "log/aria2", base: :var
    touch "aria2/aria2.session", base: :var
  end

  def caveats
    <<~EOS
      The service uses #{pkgetc}/aria2.conf.
      For JSON-RPC at http://127.0.0.1:6800/jsonrpc, use the rpc-secret from that file.
    EOS
  end

  service do
    run [opt_bin/"aria2c", "--daemon=false", "--conf-path=#{etc}/aria2/aria2.conf"]
    keep_alive true
    working_dir var/"aria2"
    log_path var/"log/aria2/aria2.log"
    error_log_path var/"log/aria2/aria2-error.log"
  end

  test do
    assert_match "aria2 version #{version}", shell_output("#{bin}/aria2c --version")
  end
end
