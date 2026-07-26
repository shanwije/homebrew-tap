class ClaudeProviderSwitcher < Formula
  desc "Terminal app for switching Claude Code between Claude and Kimi providers"
  homepage "https://github.com/shanwije/codeai-switcher"
  license "MIT"
  head "https://github.com/shanwije/codeai-switcher.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "src", "package.json", "README.md", "LICENSE"

    node = Formula["node"].opt_bin/"node"

    (bin/"claude-provider-switcher").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/src/index.js" "$@"
    SH

    (bin/"cc-switch").write <<~SH
      #!/bin/bash
      exec "#{node}" "#{libexec}/src/index.js" "$@"
    SH
  end

  test do
    output = shell_output("#{bin}/claude-provider-switcher status")
    assert_match "Provider:", output
    assert_match "Claude settings:", output
  end
end
