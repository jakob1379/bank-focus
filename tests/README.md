# Nykredit Extension Playwright Tests

Headed browser extension tests for both Chrome and Firefox using Nix-managed Playwright.

## Running Tests

From the project root:

```bash
nix run .#run-tests                                     # both browsers
nix run .#run-tests -- --project=chromium               # one browser
nix run .#run-tests -- extension.spec.ts -g "fade-out"  # one test, by name
nix run .#run-tests -- --timeout=0                      # no time limit, for debugging
```

Set `HEADLESS=true` to run without browser windows, as CI does.

The runner tests the folder you start it in, not the flake it comes from. To test
an unpacked copy of the project, go to that copy and run
`nix run <path to a clone>#run-tests`.

In CI, `Post Setup Nix cache` can keep a job busy for minutes after its tests have
passed. Look at the `Run tests` step before you go looking for a hanging test.

## Test Structure

- `playwright.config.ts` - Browser configuration with extension loading
- `fixtures.ts` - Custom fixtures for loading extensions and local HTML
- `extension.spec.ts` - Test cases

## Notes

- Tests run in **headed mode** by default as requested
- Uses the local `Nykredit Privat.html` as a test fixture
- Chrome loads the extension automatically
- Firefox has limited extension support in Playwright - tests mock the browser APIs
- The content script is manually injected for file:// URLs with mocked browser APIs
- No npm dependencies - Playwright is managed entirely by Nix
