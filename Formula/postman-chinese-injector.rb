# 由 hlmd/postman-chinese-injector 的 scripts/update-pkg-manifests.js 自动生成,请勿手改
class PostmanChineseInjector < Formula
  desc "Postman 桌面端非官方汉化工具(与 Postman, Inc. 无关)"
  homepage "https://github.com/hlmd/postman-chinese-injector"
  version "1.11.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.6/postman-chinese-injector-macos-arm64.tar.xz"
      sha256 "f8774352a3c010bf88c287fef755748799bec3ec756263f8eec675c61c201b11"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.6/postman-chinese-injector-macos-x64.tar.xz"
      sha256 "fb3d40df6c4ae2cd243c20ad374a973d40ce2f2beda6ef21569dc9e0b2a4e958"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.6/postman-chinese-injector-linux-arm64.tar.xz"
      sha256 "76883f37ae345da1a193433285a9e03a8dcd29853e2a444fc7f02be8f79fd521"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.6/postman-chinese-injector-linux-x64.tar.xz"
      sha256 "cb8cf115e217dfbb2d9d6126f3eed1b8788ccce5798b6a9b048262044fb2862d"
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
