# 由 hlmd/postman-chinese-injector 的 scripts/update-pkg-manifests.js 自动生成,请勿手改
class PostmanChineseInjector < Formula
  desc "Postman 桌面端非官方汉化工具(与 Postman, Inc. 无关)"
  homepage "https://github.com/hlmd/postman-chinese-injector"
  version "1.11.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.5/postman-chinese-injector-macos-arm64.tar.xz"
      sha256 "74e97ba8b680c1e279cad60fa05961746aedc81aa8e0efe5aadf407cee895288"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.5/postman-chinese-injector-macos-x64.tar.xz"
      sha256 "ff564fda3cdbb81a8cb0f9059a3320aafeaedf83b1fd4fc86b3b9f12bc62486c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.5/postman-chinese-injector-linux-arm64.tar.xz"
      sha256 "a060ca504db0f81da394ea46e460a83d0e14763339b7e45ad84930aacd88669a"
    end
    on_intel do
      url "https://github.com/hlmd/postman-chinese-injector/releases/download/v1.11.5/postman-chinese-injector-linux-x64.tar.xz"
      sha256 "37c92e015a1d3f4d0f257eac53182d5891ca04ae4036c4af3b2ff7210961f6ac"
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
