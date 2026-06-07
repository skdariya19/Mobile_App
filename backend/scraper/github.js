const axios = require('axios');

async function scrapeGithubTrending() {
    try {
        // Since GitHub doesn't have an official "Trending" API, we search for recently created/updated repos with 'ai' topic.
        const date = new Date();
        date.setDate(date.getDate() - 7); // Last 7 days
        const dateString = date.toISOString().split('T')[0];
        
        const url = `https://api.github.com/search/repositories?q=topic:ai+created:>${dateString}&sort=stars&order=desc&per_page=5`;
        const response = await axios.get(url, {
            headers: { 'Accept': 'application/vnd.github.v3+json' }
        });
        
        const items = response.data.items || [];
        const cueCards = items.map(repo => ({
            title: repo.full_name,
            summary: repo.description || 'No description available',
            source_url: repo.html_url,
            type: 'github_repo',
            category: 'Open Source',
            image_url: repo.owner.avatar_url,
        }));
        
        return cueCards;
    } catch (error) {
        console.error('Error scraping GitHub:', error.message);
        return [];
    }
}

module.exports = { scrapeGithubTrending };
