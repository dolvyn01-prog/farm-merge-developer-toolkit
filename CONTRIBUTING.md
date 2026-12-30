# Contributing

Thanks for considering a contribution to Farm Merge Developer Toolkit!

## Before contributing

- Read the README to understand the project's purpose and structure.
- Open an issue describing the bug or proposed improvement.
- Keep changes focused and explain the intended behavior.

## Development setup

1. Clone or download this repository.
2. Install a Luau runtime.
3. Open a terminal in the project directory.
4. Run the test suite:

   ```bash
   luau tests/run.luau
   ```

5. Run the basic example:

   ```bash
   luau examples/BasicUsage.luau
   ```

## Code guidelines

- Keep modules small and focused.
- Use clear function and variable names.
- Preserve existing behavior unless a change is intentional.
- Avoid adding unnecessary dependencies.
- Keep game-specific balance values outside utility modules.

## Tests

Add or update tests whenever behavior changes.

Run the complete test suite before submitting your changes.

Do not claim tests passed unless you actually ran them.

## Pull requests

When submitting a pull request:

1. Explain what changed and why.
2. Describe any important implementation decisions.
3. Include the test commands you ran and their actual results.
4. Mention any known limitations.

## Project boundaries

Do not add game-specific secrets, player data, private assets, or proprietary source code.
