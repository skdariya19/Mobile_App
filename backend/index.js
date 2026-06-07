require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { createClient } = require('@supabase/supabase-js');

const app = express();
app.use(cors());
app.use(express.json());

const port = process.env.PORT || 3000;

// Initialize Supabase Client
const supabaseUrl = process.env.SUPABASE_URL || 'https://xyzcompany.supabase.co';
const supabaseKey = process.env.SUPABASE_KEY || 'public-anon-key';
const supabase = createClient(supabaseUrl, supabaseKey);

app.get('/', (req, res) => {
  res.send('AI Cue Card App Backend Running!');
});

// Endpoint to get cue cards
app.get('/api/cue-cards', async (req, res) => {
  try {
    const { data, error } = await supabase
      .from('cue_cards')
      .select('*')
      .order('created_at', { ascending: false });
      
    if (error) throw error;
    res.json(data);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.listen(port, () => {
  console.log(`Server listening on port ${port}`);
});

const { runScrapers, scrapeGeneric } = require('./scraper/index');

// Add manual trigger endpoint for scraper
app.post('/api/scraper/run', async (req, res) => {
    runScrapers(); // Run async
    res.json({ message: 'Scraper started in background' });
});

app.post('/api/scraper/generic', async (req, res) => {
    const { url } = req.body;
    if (!url) return res.status(400).json({ error: 'URL is required' });
    
    const data = await scrapeGeneric(url);
    if (!data) return res.status(500).json({ error: 'Failed to scrape URL' });
    
    res.json(data);
});
