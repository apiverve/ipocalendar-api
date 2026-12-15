IPO Calendar API
============

IPO Calendar returns US initial public offerings from SEC EDGAR: companies that filed an S-1, F-1 or S-11 registration, when it went effective, when it priced and any withdrawal, with the proposed ticker, exchange, price range, offer price, shares offered and deal size read from the prospectus cover. Query a date range, or look up by company name or ticker.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.IPOCalendar.svg)](https://www.nuget.org/packages/APIVerve.API.IPOCalendar)

This is a .NET wrapper for the [IPO Calendar API](https://apiverve.com/marketplace/ipocalendar?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.IPOCalendar
```

Using the Package Manager:
```
nuget install APIVerve.API.IPOCalendar
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.IPOCalendar
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.IPOCalendar"
5. Click on the APIVerve.API.IPOCalendar package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the IPO Calendar API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.IPOCalendar;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

        var queryOptions = new IPOCalendarQueryOptions {
            From = "2026-11-01",
            To = "2026-11-30",
            Status = "priced",
            Company = "Reformation",
            Ticker = "REF",
            Limit = 25
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The IPO Calendar API documentation is found here: [https://docs.apiverve.com/ref/ipocalendar](https://docs.apiverve.com/ref/ipocalendar?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
IPO Calendar API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.IPOCalendar;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

        var queryOptions = new IPOCalendarQueryOptions {
            From = "2026-11-01",
            To = "2026-11-30",
            Status = "priced",
            Company = "Reformation",
            Ticker = "REF",
            Limit = 25
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.IPOCalendar;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

        var queryOptions = new IPOCalendarQueryOptions {
            From = "2026-11-01",
            To = "2026-11-30",
            Status = "priced",
            Company = "Reformation",
            Ticker = "REF",
            Limit = 25
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.IPOCalendar;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

        var queryOptions = new IPOCalendarQueryOptions {
            From = "2026-11-01",
            To = "2026-11-30",
            Status = "priced",
            Company = "Reformation",
            Ticker = "REF",
            Limit = 25
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.IPOCalendar;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new IPOCalendarQueryOptions {
            From = "2026-11-01",
            To = "2026-11-30",
            Status = "priced",
            Company = "Reformation",
            Ticker = "REF",
            Limit = 25
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new IPOCalendarQueryOptions {
    From = "2026-11-01",
    To = "2026-11-30",
    Status = "priced",
    Company = "Reformation",
    Ticker = "REF",
    Limit = 25
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new IPOCalendarQueryOptions {
    From = "2026-11-01",
    To = "2026-11-30",
    Status = "priced",
    Company = "Reformation",
    Ticker = "REF",
    Limit = 25
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new IPOCalendarQueryOptions {
    From = "2026-11-01",
    To = "2026-11-30",
    Status = "priced",
    Company = "Reformation",
    Ticker = "REF",
    Limit = 25
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new IPOCalendarQueryOptions {
    From = "2026-11-01",
    To = "2026-11-30",
    Status = "priced",
    Company = "Reformation",
    Ticker = "REF",
    Limit = 25
};

using (var apiClient = new IPOCalendarAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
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

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
