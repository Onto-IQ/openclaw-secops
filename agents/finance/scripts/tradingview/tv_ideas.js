const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch({
    headless: true,
    executablePath: '/snap/bin/chromium'
  });
  
  const page = await browser.newPage();
  
  try {
    await page.goto('https://www.tradingview.com/ideas/', { 
      waitUntil: 'networkidle',
      timeout: 30000 
    });
    
    await page.waitForTimeout(2000);
    
    // Get ideas
    const ideas = await page.evaluate(() => {
      const results = [];
      
      // Find all idea cards
      const cards = document.querySelectorAll('a[class*="card"], a[class*="idea"]');
      
      cards.forEach((card, i) => {
        const title = card.querySelector('[class*="title"]')?.textContent || '';
        const symbol = card.querySelector('[class*="symbol"]')?.textContent || '';
        const author = card.querySelector('[class*="author"], [class*="user"]')?.textContent || '';
        const time = card.querySelector('[class*="time"]')?.textContent || '';
        
        if (title || symbol) {
          results.push({
            title: title.trim().slice(0, 80),
            symbol: symbol.trim(),
            author: author.trim(),
            time: time.trim()
          });
        }
      });
      
      return results.slice(0, 15);
    });
    
    console.log('=== TradingView Ideas ===\n');
    ideas.forEach((idea, i) => {
      console.log(`${i+1}. ${idea.symbol} ${idea.title}`);
      console.log(`   by ${idea.author} - ${idea.time}\n`);
    });
    
  } catch (error) {
    console.error('Error:', error.message);
  } finally {
    await browser.close();
  }
})();
