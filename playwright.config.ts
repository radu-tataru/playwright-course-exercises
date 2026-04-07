import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './tests',
  /* Run tests serially — learners see predictable output before learning parallelism */
  workers: 1,
  /* Playwright exits cleanly even if no test files exist yet */
  passWithNoTests: true,
  use: {
    baseURL: 'https://www.saucedemo.com',
    /* Capture screenshot on test failure for easier debugging */
    screenshot: 'only-on-failure',
    /* Capture video on first retry — helps diagnose intermittent issues */
    video: 'on-first-retry',
  },
  projects: [
    {
      name: 'chromium',
      use: { ...devices['Desktop Chrome'] },
    },
  ],
});
