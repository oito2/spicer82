// ESLint for the CJS code run by Cinnamon (cjs/gjs): spices and the gjs test runner.
import js from '@eslint/js';

const cjs = {
    imports: 'readonly',
    global: 'readonly',
    log: 'readonly',
    logError: 'readonly',
    print: 'readonly',
    printerr: 'readonly',
    ARGV: 'readonly',
    TextDecoder: 'readonly',
    TextEncoder: 'readonly',
};

export default [
    { ignores: ['node_modules/', 'tmp/', 'builddir/'] },
    js.configs.recommended,
    {
        files: ['spices/**/*.js', 'tests/**/*.js'],
        languageOptions: { ecmaVersion: 'latest', sourceType: 'script', globals: cjs },
        rules: {
            'no-unused-vars': ['error', { argsIgnorePattern: '^_', varsIgnorePattern: '^_' }],
        },
    },
    {
        files: ['tests/**/*.test.js'],
        languageOptions: {
            globals: { describe: 'readonly', it: 'readonly', assert: 'readonly' },
        },
    },
    {
        files: ['eslint.config.mjs'],
        languageOptions: { sourceType: 'module' },
    },
];
