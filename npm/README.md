# IPO Calendar API

IPO Calendar returns US initial public offerings from SEC EDGAR: companies that filed an S-1, F-1 or S-11 registration, when it went effective, when it priced and any withdrawal, with the proposed ticker, exchange, price range, offer price, shares offered and deal size read from the prospectus cover. Query a date range, or look up by company name or ticker.

[![npm version](https://img.shields.io/npm/v/@apiverve/ipocalendar.svg)](https://www.npmjs.com/package/@apiverve/ipocalendar)

This is a JavaScript wrapper for the [IPO Calendar API](https://apiverve.com/marketplace/ipocalendar?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/ipocalendar
```

Using yarn:
```shell
yarn add @apiverve/ipocalendar
```

---

## Configuration

Before using the IPO Calendar API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The IPO Calendar API documentation is found here: [https://docs.apiverve.com/ref/ipocalendar](https://docs.apiverve.com/ref/ipocalendar?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const ipocalendarAPI = require('@apiverve/ipocalendar');
const api = new ipocalendarAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  from: "2026-11-01",
  to: "2026-11-30",
  status: "priced",
  company: "Reformation",
  ticker: "REF",
  limit: 25
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  from: "2026-11-01",
  to: "2026-11-30",
  status: "priced",
  company: "Reformation",
  ticker: "REF",
  limit: 25
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  from: "2026-11-01",
  to: "2026-11-30",
  status: "priced",
  company: "Reformation",
  ticker: "REF",
  limit: 25
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
