// Renders files/plymouth/watermark.png (the boot screen's logo + name) from
// files/branding/onehanded-remix-wordmark.svg. Run after changing the wordmark:
//   node tools/branding-bootscreen.js        (needs Playwright with Chromium)
const { chromium } = require('playwright');
const fs = require('fs'), path = require('path');
const root = path.join(__dirname, '..');
(async () => {
  const svg = fs.readFileSync(path.join(root, 'files/branding/onehanded-remix-wordmark.svg'), 'utf8')
    // a little wider than the SVG's box, so the name is never cut off
    .replace('viewBox="0 0 960 256" width="960" height="256"', 'viewBox="0 0 1024 256" width="768" height="192"');
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: 768, height: 192 }, deviceScaleFactor: 1 });
  await p.setContent(`<html><body style="margin:0;background:transparent">${svg}</body></html>`);
  await p.screenshot({ path: path.join(root, 'files/plymouth/watermark.png'), omitBackground: true,
                       clip: { x: 0, y: 0, width: 768, height: 192 } });
  await b.close();
  console.log('wrote files/plymouth/watermark.png');
})();
