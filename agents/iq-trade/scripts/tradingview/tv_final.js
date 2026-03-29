const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch({
    headless: true,
    executablePath: '/snap/bin/chromium'
  });
  
  const page = await browser.newPage();
  
  try {
    await page.goto('https://www.tradingview.com/ideas/', { 
      waitUntil: 'domcontentloaded',
      timeout: 30000 
    });
    
    await page.waitForTimeout(5000);
    
    // Get ideas from page content
    const ideas = await page.evaluate(() => {
      const results = [];
      
      // Get all text content
      const fullText = document.body.innerText;
      
      // Split by common patterns to find ideas
      const lines = fullText.split('\n').filter(l => l.trim());
      
      let currentIdea = null;
      
      lines.forEach(line => {
        // Look for idea patterns (symbol + title)
        if (line.match(/^[A-Z]{1,10}(\/|$)/) && line.length < 150) {
          if (currentIdea) results.push(currentIdea);
          currentIdea = { symbol: line.trim(), title: '' };
        } else if (currentIdea && !currentIdea.title && line.length > 20 && line.length < 200) {
          currentIdea.title = line.trim();
        }
      });
      
      if (currentIdea) results.push(currentIdea);
      
      return results.slice(0, 15);
    });
    
    console.log('=== 📈 TradingView Top Ideas ===\n');
    ideas.forEach((idea, i) => {
      console.log(`${i+1}. ${idea.symbol}`);
      console.log(`   ${idea.title.slice(0, 100)}...\n`);
    });
    
    // Also get Bitcoin ideas specifically
    const btcIdeas = await page.evaluate(() => {
      const text = document.body.innerText;
      const lines = text.split('\n');
      const results = [];
      
      lines.forEach(line => {
        if (line.includes('Bitcoin') || line.includes('BTC')) {
          if (line.length > 30 && line.length < 150) {
            results.push(line.trim());
          }
        }
      });
      
      return results.slice(0, 5);
    });
    
    console.log('=== ₿ Bitcoin Ideas ===\n');
    btcIdeas.forEach((idea, i) => {
      console.log(`${i+1}. ${idea}\n`);
    });
    
  } catch (error) {
    console.error('Error:', error.message);
  } finally {
    await browser.close();
  }
})();
