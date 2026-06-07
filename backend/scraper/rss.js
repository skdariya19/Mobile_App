const Parser = require('rss-parser');
const parser = new Parser();

const RSS_FEEDS = [
    'https://news.ycombinator.com/rss', // Generic tech, but often AI
    // Add specific AI newsletter RSS feeds here
];

async function scrapeRss() {
    let cueCards = [];
    for (const feedUrl of RSS_FEEDS) {
        try {
            const feed = await parser.parseURL(feedUrl);
            const items = feed.items.slice(0, 5).map(item => ({
                title: item.title,
                summary: item.contentSnippet || item.content || 'Read more in the article',
                source_url: item.link,
                type: 'news',
                category: 'News',
                image_url: 'https://via.placeholder.com/400x200?text=News', 
            }));
            cueCards = cueCards.concat(items);
        } catch (error) {
            console.error(`Error scraping RSS ${feedUrl}:`, error.message);
        }
    }
    return cueCards;
}

module.exports = { scrapeRss };
