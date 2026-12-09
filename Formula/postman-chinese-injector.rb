# 由 hlmd/postman-chinese-injector 的 scripts/update-pkg-manifests.js 自动生成,请勿手改
class PostmanChineseInjector < Formula
  desc "Postman 桌面端非官方汉化工具(与 Postman, Inc. 无关)"
  homepage "https://github.com/hlmd/postman-chinese-injector"
  version "1.11.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.8/postman-chinese-injector-macos-arm64.tar.xz"
      sha256 "d8cc5369482250fce33de93d125bf487303f3e87465e6dd009dd40549a243802"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.8/postman-chinese-injector-macos-x64.tar.xz"
      sha256 "7e5c62eb614852ff7dd01a6ce5bc7abd859e58944c8c045fb1b24d80ea639ac9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.8/postman-chinese-injector-linux-arm64.tar.xz"
      sha256 "b7a325682c49d13e49eba9ad34b8ab5f00c5c79edd86fdd7da464bb76d557148"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.8/postman-chinese-injector-linux-x64.tar.xz"
      sha256 "967aa19df99062ed7e22870a0e89fe7a3fa53b9c5533b6bb79ad67c5d892bfc0"
    end
  end

  def install
    binary = Dir["postman-chinese-injector-*"].first
    chmod 0755, binary
    bin.install binary => "postman-chinese-injector"
  end

  def caveats
    <<~EOS
      运行前请完全退出 Postman。
      注入: postman-chinese-injector    繁體: postman-chinese-injector --lang zh-TW    还原: postman-chinese-injector restore    帮助: postman-chinese-injector -h
      程序由 Homebrew 管理（已关闭自更新），升级请用：brew upgrade postman-chinese-injector
      Linux 上 Postman 装在 /opt 等系统目录时可能需要 sudo。
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/postman-chinese-injector --version")
  end
end
