# Publishing Prue to RubyGems.org

This document outlines the steps for releasing new versions of the Prue gem to RubyGems.org.

---

## 1. Pre-Release Checklist

Before publishing, ensure the following:

*   **Version Number:** Manually verify that the version number in `lib/prue/version.rb` is correct and incremented appropriately (e.g., `0.1.0`).
*   **CHANGELOG.md:** Ensure `CHANGELOG.md` has a heading for the new version (e.g., `## v0.1.0`). A detailed list of changes is not strictly required for the first release but is good practice for subsequent ones.
*   **Gemspec:** Confirm that `prue.gemspec` is correctly filled out, especially `spec.authors`, `spec.homepage`, and `spec.metadata["allowed_push_host"]`.
*   **Tests Pass:** Run the full test suite (`bundle exec rspec`) to ensure all functionality is working as expected.

---

## 2. Publishing Steps

1.  **Ensure you are in the `prue` directory.**
2.  **Run the `release` Rake task:**
    ```bash
    bundle exec rake release
    ```
    This task will:
    *   Run tests (rspec).
    *   Build the gem (`gem build prue.gemspec`).
    *   Push the gem to RubyGems.org (`gem push prue-X.Y.Z.gem`).

    **Note:** The `gem push` command will require your RubyGems.org credentials if you haven't configured them on your system.

---

## 3. Post-Release Verification

After successfully publishing the gem:

*   **Check RubyGems.org:** Navigate to `https://rubygems.org/gems/prue` (or search for `prue` on RubyGems.org) and verify that the gem's page appears correctly, including the version number, description, and links.
*   **Test Installation (Optional but Recommended):** In a new, clean project directory, try to install and use the gem to ensure it works as expected:
    ```bash
    mkdir test_project
    cd test_project
    bundle init
    echo "gem 'prue'" >> Gemfile
    bundle install
    irb
    require 'prue'
    Prue.person
    ```
