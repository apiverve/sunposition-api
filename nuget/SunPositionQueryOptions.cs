using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.SunPosition
{
    /// <summary>
    /// Query options for the Sun Position API
    /// </summary>
    public class SunPositionQueryOptions
    {
        /// <summary>
        /// The latitude of the location
        /// </summary>
        [JsonProperty("lat")]
        public double Lat { get; set; }

        /// <summary>
        /// The longitude of the location
        /// </summary>
        [JsonProperty("lon")]
        public double Lon { get; set; }

        /// <summary>
        /// The date to get the sun position data for (MM-DD-YYYY or YYYY-MM-DD). An ISO date-time such as 2026-06-21T13:30:00 is also accepted and supplies the time; with Z or an offset it is read as that exact instant. Years 1700 to 2300 are supported
        /// </summary>
        [JsonProperty("date")]
        public string Date { get; set; }

        /// <summary>
        /// The time of day for the calculation (HH:mm, 24-hour; HH:mm:ss and 12-hour times such as 1:30 PM are also accepted, seconds are ignored), read in the timezone of the coordinates. Defaults to 00:00 if not provided
        /// </summary>
        [JsonProperty("time")]
        public string Time { get; set; }

        /// <summary>
        /// IANA timezone to read the date and time in, such as America/Los_Angeles. Defaults to the timezone of the coordinates
        /// </summary>
        [JsonProperty("timezone")]
        public string Timezone { get; set; }
    }
}
