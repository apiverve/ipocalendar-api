# IPO Calendar API - Ruby Gem

IPO Calendar returns US initial public offerings from SEC EDGAR: companies that filed an S-1, F-1 or S-11 registration, when it went effective, when it priced and any withdrawal, with the proposed ticker, exchange, price range, offer price, shares offered and deal size read from the prospectus cover. Query a date range, or look up by company name or ticker.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_ipocalendar'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_ipocalendar
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_ipocalendar'

# Initialize the client
client = APIVerve::Ipocalendar::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  from: "2026-11-01",
  to: "2026-11-30",
  status: "priced",
  company: "Reformation",
  ticker: "REF",
  limit: 25
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ from: "2026-11-01", to: "2026-11-30", status: "priced", company: "Reformation", ticker: "REF", limit: 25 })
  puts response["data"]
rescue APIVerve::Ipocalendar::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Ipocalendar::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Ipocalendar::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "from": "2026-11-09",
    "to": "2026-12-09",
    "status": "priced",
    "count": 5,
    "totalMatches": 5,
    "ipos": [
      {
        "company": "Football Manager SPAC Inc.",
        "cik": 2133939,
        "ticker": "FBLLU",
        "exchange": "Nasdaq",
        "status": "priced",
        "formType": "S-1",
        "firstFilingDate": "2026-09-09",
        "latestFilingDate": "2026-11-30",
        "effectiveDate": "2026-12-03",
        "pricedDate": "2026-12-04",
        "withdrawnDate": null,
        "amendmentCount": 2,
        "priceLow": null,
        "priceHigh": null,
        "offerPrice": null,
        "sharesOffered": 8000000,
        "dealSize": null,
        "dealSizeEstimated": null,
        "isSpac": true,
        "industry": "Blank Checks",
        "sicCode": 6770,
        "stateOfIncorporation": "E9",
        "registrationUrl": "https://www.sec.gov/Archives/edgar/data/2133939/000110465926132765/tmb-20261130xs1a.htm",
        "prospectusUrl": "https://www.sec.gov/Archives/edgar/data/2133939/000110465926134497/tmb-20261130x424b4.htm"
      },
      {
        "company": "Research Alliance Corp V",
        "cik": 2137779,
        "ticker": "RACV",
        "exchange": "Nasdaq Capital Market",
        "status": "priced",
        "formType": "S-1",
        "firstFilingDate": "2026-11-09",
        "latestFilingDate": "2026-11-09",
        "effectiveDate": "2026-12-01",
        "pricedDate": "2026-12-02",
        "withdrawnDate": null,
        "amendmentCount": 0,
        "priceLow": 10,
        "priceHigh": 10,
        "offerPrice": 10,
        "sharesOffered": 6200000,
        "dealSize": 62000000,
        "dealSizeEstimated": false,
        "isSpac": true,
        "industry": "Blank Checks",
        "sicCode": 6770,
        "stateOfIncorporation": "E9",
        "registrationUrl": "https://www.sec.gov/Archives/edgar/data/2137779/000119312526452284/d154414ds1.htm",
        "prospectusUrl": "https://www.sec.gov/Archives/edgar/data/2137779/000119312526485374/d154414d424b4.htm"
      },
      {
        "company": "Uptrend Holdings Ltd",
        "cik": 2046370,
        "ticker": null,
        "exchange": "OTCQB",
        "status": "priced",
        "formType": "F-1",
        "firstFilingDate": "2025-05-20",
        "latestFilingDate": "2026-11-12",
        "effectiveDate": "2026-11-25",
        "pricedDate": "2026-11-30",
        "withdrawnDate": null,
        "amendmentCount": 13,
        "priceLow": 1.5,
        "priceHigh": 1.5,
        "offerPrice": 1.5,
        "sharesOffered": 2500000,
        "dealSize": 3750000,
        "dealSizeEstimated": false,
        "isSpac": false,
        "industry": "General Bldg Contractors - Nonresidential Bldgs",
        "sicCode": 1540,
        "stateOfIncorporation": null,
        "registrationUrl": "https://www.sec.gov/Archives/edgar/data/2046370/000121390026118316/ea0221953-28.htm",
        "prospectusUrl": "https://www.sec.gov/Archives/edgar/data/2046370/000121390026124757/ea0221953-30.htm"
      },
      {
        "company": "Anthropic, PBC",
        "cik": 2130357,
        "ticker": "ANT",
        "exchange": "Nasdaq Global Select Market",
        "status": "priced",
        "formType": "S-1",
        "firstFilingDate": "2026-10-26",
        "latestFilingDate": "2026-11-17",
        "effectiveDate": "2026-11-18",
        "pricedDate": "2026-11-19",
        "withdrawnDate": null,
        "amendmentCount": 3,
        "priceLow": 70,
        "priceHigh": 78,
        "offerPrice": 83,
        "sharesOffered": 980000000,
        "dealSize": 81340000000,
        "dealSizeEstimated": false,
        "isSpac": false,
        "industry": "Services-Prepackaged Software",
        "sicCode": 7372,
        "stateOfIncorporation": "DE",
        "registrationUrl": "https://www.sec.gov/Archives/edgar/data/2130357/000162828026074338/anthropicpbc-sx1ax3.htm",
        "prospectusUrl": "https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm"
      },
      {
        "company": "WINDWARD BIO GROUP AG",
        "cik": 2145089,
        "ticker": "WWB",
        "exchange": "Nasdaq Global Select Market",
        "status": "priced",
        "formType": "F-1",
        "firstFilingDate": "2026-10-23",
        "latestFilingDate": "2026-11-09",
        "effectiveDate": "2026-11-12",
        "pricedDate": "2026-11-16",
        "withdrawnDate": null,
        "amendmentCount": 2,
        "priceLow": 16,
        "priceHigh": 18,
        "offerPrice": 17,
        "sharesOffered": 10294117,
        "dealSize": 174999989,
        "dealSizeEstimated": false,
        "isSpac": false,
        "industry": "Biological Products, (No Diagnostic Substances)",
        "sicCode": 2836,
        "stateOfIncorporation": "V8",
        "registrationUrl": "https://www.sec.gov/Archives/edgar/data/2145089/000119312526452536/d111653df1a.htm",
        "prospectusUrl": "https://www.sec.gov/Archives/edgar/data/2145089/000119312526461203/d111653d424b4.htm"
      }
    ],
    "dataThrough": "2026-12-07"
  }
}
```

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/ipocalendar?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/ipocalendar?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/ipocalendar?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
