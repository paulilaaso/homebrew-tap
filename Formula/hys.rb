class Hys < Formula
  desc "RSS Reader for Digital Minimalists"
  homepage "https://github.com/paulilaaso/hys"
  url "https://github.com/paulilaaso/hys/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "a73f72e0c4ebd562082c1c90e8593b0466731a9b9b698bbd7b5ab5eb93edef18"
  license "MIT"

  depends_on "pkg-config" => :build
  depends_on "zig@0.17" => :build
  depends_on "curl"

  def install
    ENV.prepend_path "PATH", formula_opt_bin("zig@0.17")

    curl = Formula["curl"]

    system "zig", "build", "install",
           "--prefix", prefix,
           "-Doptimize=ReleaseSafe",
           "-Dcurl_include_path=#{curl.opt_include}",
           "-Dcurl_lib_path=#{curl.opt_lib}"
  end

  test do
    assert_match "hys", shell_output("#{bin}/hys --version")
  end
end
