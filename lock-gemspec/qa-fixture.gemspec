Gem::Specification.new do |s|
  s.name = "qa-fixture"
  s.version = "0.1.0"
  s.summary = "IVAS QA fixture"
  s.authors = ["QA"]
  s.files = []
  s.add_dependency "rack", ">= 2.0"
  s.add_dependency "activesupport", "~> 5.2"
  s.add_runtime_dependency "rainbow", "~> 3.0"
  s.add_development_dependency "rake", "~> 12.3"
end
