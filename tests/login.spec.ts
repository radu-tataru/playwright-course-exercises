import { test, expect } from '@playwright/test';

// Session 0 — First Playwright test
// Tests the Swag Labs login page using the standard_user credentials.
// This is the complete version of what you will write during Session 0.

test('login with valid credentials navigates to inventory page', async ({ page }) => {
  await page.goto('/');
  await page.getByPlaceholder('Username').fill('standard_user');
  await page.getByPlaceholder('Password').fill('secret_sauce');
  await page.getByRole('button', { name: 'Login' }).click();
  await expect(page).toHaveURL(/.*inventory/);
  await expect(page.getByText('Products')).toBeVisible();
});

test('login with invalid credentials shows error message', async ({ page }) => {
  await page.goto('/');
  await page.getByPlaceholder('Username').fill('standard_user');
  await page.getByPlaceholder('Password').fill('wrong_password');
  await page.getByRole('button', { name: 'Login' }).click();
  await expect(page.getByTestId('error')).toBeVisible();
});
