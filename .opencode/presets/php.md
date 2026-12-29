# Preset: PHP (Plain / PSR-4)
- **LANGUAGE:** `PHP 8.2+`
- **PACKAGE_MANAGER:** `composer`
- **BUILD_CMD:** `composer validate --strict`
- **LINT_CMD:** `./vendor/bin/phpstan analyse`
- **TEST_CMD:** `./vendor/bin/pest`
- **IDIOMS:**
  - `declare(strict_types=1);` in every PHP file; PSR-4 autoloading and PSR-12 formatting.
  - Use `readonly class`, typed properties, and backed `enum` for domain shapes and error states.
  - Keep `src/Domain/` pure and decoupled from HTTP superglobals (`$_GET`, `$_POST`) or CLI I/O; inject storage/clock via interfaces.
