# Copyright 2026 Finley Burns
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
class Imgconvert < Formula
  desc "Local image converter with metadata stripping and pixel redaction"
  homepage "https://github.com/grandAdmiralThrawn777/imgconvert"
  url "https://github.com/grandAdmiralThrawn777/imgconvert/releases/download/v0.2.0/imgconvert-0.2.0.tar.gz"
  version "0.2.0"
  sha256 "ea2b6e0c4fc1ac4bb4cb3bb3b78574065c70990078c3ee44a2cdf1eeded2257a"
  license "Apache-2.0"

  depends_on "imagemagick"
  depends_on "python@3.15"

  def install
    inreplace "bin/imgconvert", "#!/usr/bin/env python3", "#!#{formula_opt_bin("python@3.15")}/python3.15"
    bin.install "bin/imgconvert"
  end

  test do
    assert_match "imgconvert #{version}", shell_output("#{bin}/imgconvert --version")
    assert_match "--redact", shell_output("#{bin}/imgconvert --help")
  end
end
