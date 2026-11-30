# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name        = "mocoso"
  s.version     = "1.2.3"
  s.summary     = "A simple stub & mock library."
  s.description = s.summary
  s.author      = "Francesco Rodríguez"
  s.email       = "frodsan@me.com"
  s.homepage    = "https://github.com/frodsan/mocoso"
  s.license     = "MIT"

  s.metadata = {
    "source_code_uri" => "https://github.com/frodsan/mocoso",
    "bug_tracker_uri" => "https://github.com/frodsan/mocoso/issues",
    "rubygems_mfa_required" => "true"
  }

  s.files = Dir["LICENSE", "README.md", "lib/**/*.rb"]

  s.add_development_dependency "cutest"
  s.add_development_dependency "rake"
end
