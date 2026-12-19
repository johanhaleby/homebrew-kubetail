class Kubetail < Formula
  desc "Tail logs from multiple Kubernetes pods at the same time"
  homepage "https://github.com/johanhaleby/kubetail"
  url "https://github.com/johanhaleby/kubetail/archive/refs/tags/2.0.0.tar.gz"
  sha256 "ee5d340c8232bab399f40c54fe253135dc5b843075c889043ba8eb5ca7215906"
  head "https://github.com/johanhaleby/kubetail.git"

  option "with-short-names", "link as \"kt\" instead"

  def install
    bin.install "kubetail" => build.with?("short-names") ? "kt" : "kubetail"
    bash_completion.install "completion/kubetail.bash"
    zsh_completion.install "completion/kubetail.zsh" => "_kubetail"
    fish_completion.install "completion/kubetail.fish"
  end

  test do
    name = build.with?("short-names") ? "kt" : "kubetail"
    # kubetail looks for kubectl before it parses any option
    ENV["KUBECTL_BIN"] = "true"
    assert_match "tail multiple Kubernetes pod logs", shell_output("#{bin}/#{name} --help")
    assert_match version.to_s, shell_output("#{bin}/#{name} --version") unless build.head?
  end
end
