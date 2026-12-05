# 由 hlmd/postman-chinese-injector 的 scripts/update-pkg-manifests.js 自动生成,请勿手改
class PostmanChineseInjector < Formula
  desc "Postman 桌面端非官方汉化工具(与 Postman, Inc. 无关)"
  homepage "https://github.com/hlmd/postman-chinese-injector"
  version "1.11.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.7/postman-chinese-injector-macos-arm64.tar.xz"
      sha256 "5393bb33348cfb3aecea18b2af79f7fd938676a92edf9ee86f06c1834201785a"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.7/postman-chinese-injector-macos-x64.tar.xz"
      sha256 "4002a3a2c9df2877ffb0d07fa0c2a8f5a3b17871331f3e06bdcc2d360ef043c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.7/postman-chinese-injector-linux-arm64.tar.xz"
      sha256 "999d05fa3032b2651dbebb053a6d0acf0c415bc958a4082db92e61a8ecb6bb5b"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.7/postman-chinese-injector-linux-x64.tar.xz"
      sha256 "ee64305dea048d5b1057bb0f35036de13892a8691fefb1fa091f725c373a6bb1"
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
