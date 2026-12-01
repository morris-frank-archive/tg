# This repo is its own tap: brew tap morris-frank/telegram-send https://github.com/morris-frank/telegram-send
# HEAD-only on purpose: no release tarballs to cut, `brew upgrade --fetch-HEAD` pulls main.
class TelegramSend < Formula
  desc "Post a message, file or audio to Telegram from the shell"
  homepage "https://github.com/morris-frank/telegram-send"
  head "https://github.com/morris-frank/telegram-send.git", branch: "main"
  license "MIT"

  depends_on "jq"

  def install
    bin.install "telegram-send"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/telegram-send --help 2>&1")
  end
end
