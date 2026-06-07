const axios = require('axios');
const cheerio = require('cheerio');

async function scrapeGeneric(url) {
    try {
        const response = await axios.get(url);
        const $ = cheerio.load(response.data);
        
        // Basic meta tag extraction
        const title = $('head > title').text() || $('meta[property="og:title"]').attr('content') || 'Unknown Title';
        const summary = $('meta[name="description"]').attr('content') || $('meta[property="og:description"]').attr('content') || 'No description found.';
        const imageUrl = $('meta[property="og:image"]').attr('content') || 'https://via.placeholder.com/400x200?text=Web';

        return {
            title,
            summary,
            source_url: url,
            type: 'generic_web',
            category: 'Web',
            image_url: imageUrl
        };
    } catch (error) {
        console.error(`Error scraping ${url}:`, error.message);
        return null;
    }
}

module.exports = { scrapeGeneric };
