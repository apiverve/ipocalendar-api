/**
 * Basic Example - IPO Calendar API
 *
 * This example demonstrates how to use the IPO Calendar API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const ipocalendarAPI = require('../index.js');

// Initialize the API client
const api = new ipocalendarAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  from: "2026-11-01",
  to: "2026-11-30",
  status: "priced",
  company: "Reformation",
  ticker: "REF",
  limit: 25
};

// Make the API request using callback
console.log('Making request to IPO Calendar API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
