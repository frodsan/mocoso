# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name        = "mocoso"
  s.version     = "2.0.0"
  s.summary     = "A Ruby stub and mock library in 30 lines of code"
  s.description = s.summary
  s.author      = "Francesco Rodríguez"
  s.email       = "frodsan@me.com"
  s.homepage    = "https://github.com/frodsan/mocoso"
  s.license     = "MIT"

  s.required_ruby_version = ">= 3.3"

  s.metadata = {
    "source_code_uri" => "https://github.com/frodsan/mocoso",
    "changelog_uri" => "https://github.com/frodsan/mocoso/blob/master/CHANGELOG.md",
    "bug_tracker_uri" => "https://github.com/frodsan/mocoso/issues",
    "rubygems_mfa_required" => "true"
  }

  s.files = Dir["CHANGELOG.md", "LICENSE", "README.md", "lib/**/*.rb"]

  s.add_development_dependency "cutest"
  s.add_development_dependency "rake"
end
