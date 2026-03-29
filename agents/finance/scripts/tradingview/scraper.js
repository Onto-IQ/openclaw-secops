const { chromium } = require('playwright');

(async () => {
  const browser = await chromium.launch({
    headless: true,
    executablePath: '/snap/bin/chromium'
  });
  
  const page = await browser.newPage();
  
  try {
    // Go to TradingView ideas page
    await page.goto('https://www.tradingview.com/ideas/', { 
      waitUntil: 'networkidle',
      timeout: 30000 
    });
    
    // Wait for content to load
    await page.waitForTimeout(3000);
    
    // Get page title
    const title = await page.title();
    console.log('Page Title:', title);
    
    // Try to get some content
    const content = await page.evaluate(() => {
      // Try to find idea cards
      const cards = document.querySelectorAll('[class*="idea"], [class*="card"]');
      const texts = Array.from(cards).slice(0, 10).map(c => c.textContent?.slice(0, 100)).filter(Boolean);
      return texts;
    });
    
    console.log('Found elements:', content.length);
    console.log('Sample:', content.slice(0, 5));
    
  } catch (error) {
    console.error('Error:', error.message);
  } finally {
    await browser.close();
  }
})();
