/**
 * IPO Calendar API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the IPO Calendar API.
 * API Documentation: https://docs.apiverve.com/ref/ipocalendar
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/ipocalendar';

/**
 * Make a GET request to the IPO Calendar API
 */
async function callIPOCalendarAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            from: &#x27;2026-11-01&#x27;,
            to: &#x27;2026-11-30&#x27;,
            status: &#x27;priced&#x27;,
            company: &#x27;Reformation&#x27;,
            ticker: &#x27;REF&#x27;
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callIPOCalendarAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
