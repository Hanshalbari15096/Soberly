import { test, expect } from '@playwright/test';

const SLIDES = [
  { sceneId: 'cover', time: 6 },
  { sceneId: 'problem', time: 18 },
  { sceneId: 'solution', time: 30 },
  { sceneId: 'demo', time: 42 },
  { sceneId: 'architecture', time: 54 },
  { sceneId: 'ai-safety', time: 66 },
  { sceneId: 'impact', time: 78 },
];

test.describe('MuktiPath Pitch Deck', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('http://localhost:3005');
    await page.waitForLoadState('networkidle');
    // Wait for hyperframes to initialize - try multiple approaches
    await page.waitForFunction(() => {
      const slideshow = document.querySelector('hyperframes-slideshow');
      if (!slideshow) return false;
      const player = slideshow.querySelector('hyperframes-player');
      if (!player) return false;
      return player.shadowRoot?.querySelector('iframe') !== null;
    }, { timeout: 60000 });

    // Wait for iframe content to load
    await page.waitForFunction(() => {
      const slideshow = document.querySelector('hyperframes-slideshow');
      const player = slideshow?.querySelector('hyperframes-player');
      const iframe = player?.shadowRoot?.querySelector('iframe');
      return iframe?.contentWindow !== null;
    }, { timeout: 60000 });
  });

  for (const slide of SLIDES) {
    test(`Slide: ${slide.sceneId} at ${slide.time}s`, async ({ page }) => {
      // Seek to the slide's time via postMessage to the player
      await page.evaluate((t) => {
        const slideshow = document.querySelector('hyperframes-slideshow');
        const player = slideshow?.querySelector('hyperframes-player');
        const iframe = player?.shadowRoot?.querySelector('iframe');
        if (iframe?.contentWindow) {
          iframe.contentWindow.postMessage({ type: 'hf-seek', time: t }, '*');
        }
      }, slide.time);

      // Wait for render to settle
      await page.waitForTimeout(1000);

      // Screenshot the audience view (iframe)
      const slideshow = await page.$('hyperframes-slideshow');
      const player = await slideshow?.$('hyperframes-player');
      const iframe = await player?.$('iframe');
      const screenshot = await iframe?.screenshot({
        path: `tests/snapshots/${slide.sceneId}.png`,
        clip: { x: 0, y: 0, width: 1920, height: 1080 },
      });

      expect(screenshot).toBeTruthy();
    });
  }
});