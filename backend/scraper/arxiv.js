const axios = require('axios');
const xml2js = require('xml2js');

async function scrapeArxiv() {
    try {
        const query = 'all:artificial intelligence OR all:machine learning';
        const url = `http://export.arxiv.org/api/query?search_query=${encodeURIComponent(query)}&start=0&max_results=5&sortBy=submittedDate&sortOrder=descending`;
        
        const response = await axios.get(url);
        const parser = new xml2js.Parser({ explicitArray: false });
        const result = await parser.parseStringPromise(response.data);
        
        const entries = result.feed.entry || [];
        const cueCards = (Array.isArray(entries) ? entries : [entries]).map(entry => ({
            title: entry.title.replace(/\n/g, ' ').trim(),
            summary: entry.summary.replace(/\n/g, ' ').trim(),
            source_url: entry.id,
            type: 'research_paper',
            category: 'Research',
            image_url: 'https://via.placeholder.com/400x200?text=Arxiv+Paper', // Fallback or generate
        }));
        
        return cueCards;
    } catch (error) {
        console.error('Error scraping Arxiv:', error.message);
        return [];
    }
}

module.exports = { scrapeArxiv };
