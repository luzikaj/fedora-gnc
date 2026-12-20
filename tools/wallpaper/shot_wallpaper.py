import os
HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "..", "..", "files", "wallpapers")
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    b = p.chromium.launch()
    for name, html, w, h, scale in [
            ("onehanded-remix-2560x1440.png", "wallpaper.html", 2560, 1440, 1),
            ("onehanded-remix-1920x1080.png", "wallpaper.html", 2560, 1440, 0.75),
            # portrait: a screen turned on its side (e.g. the BenQ)
            ("onehanded-remix-portrait-1440x2560.png", "wallpaper-portrait.html", 1440, 2560, 1),
            ("onehanded-remix-portrait-1080x1920.png", "wallpaper-portrait.html", 1440, 2560, 0.75)]:
        pg = b.new_page(viewport={"width": w, "height": h}, device_scale_factor=scale)
        pg.goto("file://" + os.path.join(HERE, html)); pg.wait_for_timeout(400)
        over = pg.evaluate("""() => [...document.querySelectorAll('.row, .card, .legend div, footer div')].filter(r => r.scrollWidth > r.clientWidth + 1).map(r=>r.textContent.slice(0,40))""")
        h = pg.evaluate("document.querySelector('footer').getBoundingClientRect().bottom")
        print(name, "overflow:", over, "content bottom:", round(h))
        pg.screenshot(path=os.path.join(OUT, name)); pg.close()
    b.close()
