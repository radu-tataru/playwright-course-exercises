import tseslint from '@typescript-eslint/eslint-plugin';
import tsParser from '@typescript-eslint/parser';

export default [
  {
    files: ['**/*.ts'],
    languageOptions: {
      parser: tsParser,
      parserOptions: {
        project: './tsconfig.json',
        tsconfigRootDir: import.meta.dirname,
      },
    },
    plugins: {
      '@typescript-eslint': tseslint,
    },
    rules: {
      /* Core course rule: missing await on Playwright calls is a silent bug.
         This rule catches it immediately in the editor, before tests run. */
      '@typescript-eslint/no-floating-promises': 'error',
      /* Companion rule: prevents unhandled promise rejections */
      '@typescript-eslint/no-misused-promises': 'error',
    },
  },
];
