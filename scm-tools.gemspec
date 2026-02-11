# frozen_string_literal: true

require_relative "lib/scm_tools/version"

Gem::Specification.new do |spec|
  spec.name = "scm-tools"
  spec.version = ScmTools::VERSION
  spec.authors = ["Matthew Bellantoni"]
  spec.email = ["mjbellantoni@gmail.com"]

  spec.summary = "Git wrapper with commit message validation"
  spec.description = "A trusted git wrapper that validates commit messages for length and branding rules"
  spec.homepage = "https://github.com/mjbellantoni/scm-tools"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.chdir(__dir__) do
    Dir["{lib,exe}/**/*", "LICENSE.txt", "README.md"].reject { |f| File.directory?(f) }
  end
  spec.bindir = "exe"
  spec.executables = ["scm-tools-git"]
  spec.require_paths = ["lib"]
end
