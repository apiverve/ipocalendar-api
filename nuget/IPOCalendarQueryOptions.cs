using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.IPOCalendar
{
    /// <summary>
    /// Query options for the IPO Calendar API
    /// </summary>
    public class IPOCalendarQueryOptions
    {
        /// <summary>
        /// Start date (YYYY-MM-DD) for the deal's latest activity: priced, withdrawn, effective or last filing. Defaults to 30 days before to.
        /// </summary>
        [JsonProperty("from")]
        public string From { get; set; }

        /// <summary>
        /// End date (YYYY-MM-DD). Defaults to today, or 30 days after from. The range can span up to 366 days.
        /// </summary>
        [JsonProperty("to")]
        public string To { get; set; }

        /// <summary>
        /// filed, effective, priced, withdrawn, or upcoming (filed or effective)
        /// </summary>
        [JsonProperty("status")]
        public string Status { get; set; }

        /// <summary>
        /// Part of the company name, at least 2 letters or digits. Searches every deal on record, not just the date range.
        /// </summary>
        [JsonProperty("company")]
        public string Company { get; set; }

        /// <summary>
        /// The proposed or listed ticker. Searches every deal on record.
        /// </summary>
        [JsonProperty("ticker")]
        public string Ticker { get; set; }

        /// <summary>
        /// Results to return, 1-200. Paid plans default to 50; the Free plan returns 10.
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
