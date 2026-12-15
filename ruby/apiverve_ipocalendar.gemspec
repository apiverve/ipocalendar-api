# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_ipocalendar"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "IPO Calendar API - Ruby Client"
  spec.description   = "IPO Calendar returns US initial public offerings from SEC EDGAR: companies that filed an S-1, F-1 or S-11 registration, when it went effective, when it priced and any withdrawal, with the proposed ticker, exchange, price range, offer price, shares offered and deal size read from the prospectus cover. Query a date range, or look up by company name or ticker."
  spec.homepage      = "https://apiverve.com/marketplace/ipocalendar?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/ipocalendar-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/ipocalendar"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
