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
    
    // Get page HTML for debugging
    const html = await page.content();
    console.log('Page length:', html.length);
    
    // Try different selectors
    const ideas = await page.evaluate(() => {
      const results = [];
      
      // Try to find any links that might be ideas
      const allLinks = document.querySelectorAll('a');
      allLinks.forEach(link => {
        const href = link.getAttribute('href') || '';
        const text = link.textContent || '';
        
        // Look for idea URLs
        if (href.includes('/ideas/') && !href.includes('/ideas/')) {
          results.push({
            text: text.trim().slice(0, 100),
            href: href
          });
        }
      });
      
      return results.slice(0, 10);
    });
    
    console.log('Found:', ideas);
    
    // Alternative: Get content from specific sections
    const content = await page.evaluate(() => {
      // Get all text content
      const body = document.body;
      return body.innerText.slice(0, 3000);
    });
    
    console.log('\n=== Page Content (first 3000 chars) ===\n');
    console.log(content);
    
  } catch (error) {
    console.error('Error:', error.message);
  } finally {
    await browser.close();
  }
})();
