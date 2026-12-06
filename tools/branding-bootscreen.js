// Renders files/plymouth/watermark.png (the boot screen's logo + name) from
// files/branding/onehanded-remix-wordmark.svg, with the release after "Fedora"
// ("Fedora 45 GNC"). Run after changing the wordmark or moving to a new release:
//   node tools/branding-bootscreen.js [RELEASE]     (default 45; needs Playwright)
const { chromium } = require('playwright');
const fs = require('fs'), path = require('path');
const root = path.join(__dirname, '..');
const release = process.argv[2] || '45';
const SCALE = 0.75;   // SVG units -> picture pixels (225 px high)
(async () => {
  let svg = fs.readFileSync(path.join(root, 'files/branding/onehanded-remix-wordmark.svg'), 'utf8');
  // The release right after "Fedora", in its colour: "Fedora 45" is the base,
  // "GNC" (green) the kit on top of it.
  svg = svg.replace('<tspan fill="url(#txt)">Fedora </tspan>',
                    `<tspan fill="url(#txt)">Fedora ${release} </tspan>`);
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: 2000, height: 400 }, deviceScaleFactor: 1 });
  await p.setContent(`<html><body style="margin:0;background:transparent">${svg}</body></html>`);
  // Size the picture to what's drawn, so nothing is cut off whatever the name.
  const right = await p.evaluate(() => {
    const s = document.querySelector('svg'); const bb = s.getBBox(); return bb.x + bb.width;
  });
  const wUnits = Math.ceil(right + 16), w = Math.round(wUnits * SCALE), h = Math.round(300 * SCALE);
  await p.evaluate(([wu, w, h]) => {
    const s = document.querySelector('svg');
    s.setAttribute('viewBox', `0 0 ${wu} 300`); s.setAttribute('width', w); s.setAttribute('height', h);
  }, [wUnits, w, h]);
  await p.screenshot({ path: path.join(root, 'files/plymouth/watermark.png'), omitBackground: true,
                       clip: { x: 0, y: 0, width: w, height: h } });
  await b.close();
  console.log(`wrote files/plymouth/watermark.png (${w}x${h}, release ${release})`);
})();
