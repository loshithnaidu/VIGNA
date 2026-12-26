import { configDefaults, defineConfig } from 'vitest/config';

export default defineConfig({
  test: {
    environment: 'node',
    include: ['test/**/*.test.ts'],
    // Browser suites are run separately by Playwright.
    exclude: [...configDefaults.exclude, 'test/e2e/**'],
  },
});
