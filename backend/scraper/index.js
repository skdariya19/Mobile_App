const { scrapeArxiv } = require('./arxiv');
const { scrapeGithubTrending } = require('./github');
const { scrapeRss } = require('./rss');
const { scrapeGeneric } = require('./generic');
const cron = require('node-cron');
const { createClient } = require('@supabase/supabase-js');
require('dotenv').config({ path: '../.env' });

const supabaseUrl = process.env.SUPABASE_URL || 'https://xyzcompany.supabase.co';
const supabaseKey = process.env.SUPABASE_KEY || 'public-anon-key';
const supabase = createClient(supabaseUrl, supabaseKey);

async function runScrapers() {
    console.log('Running scrapers...');
    try {
        const arxivData = await scrapeArxiv();
        const githubData = await scrapeGithubTrending();
        const rssData = await scrapeRss();
        
        const allData = [...arxivData, ...githubData, ...rssData];
        
        // Basic filtering to ensure AI relevance could be added here
        
        console.log(`Scraped ${allData.length} items. Saving to database...`);
        
        // Normally we'd use Supabase to save:
        /*
        if (allData.length > 0) {
            const { error } = await supabase.from('cue_cards').upsert(allData, { onConflict: 'source_url' });
            if (error) console.error('Supabase save error:', error);
        }
        */
        console.log('Scraping finished successfully.');
    } catch (error) {
        console.error('Error running scrapers:', error);
    }
}

// Run every hour
cron.schedule('0 * * * *', () => {
    runScrapers();
});

module.exports = { runScrapers, scrapeGeneric };
