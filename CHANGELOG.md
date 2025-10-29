# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.0.0] - 2025-10-29

### Breaking Changes
- **Ruby Version Requirement**: Updated minimum Ruby version from 1.9.3 to 2.7
  - Ruby 1.9.3 reached end-of-life in 2014 and is no longer secure
  - Modern dependencies require Ruby 2.7+
  - Tested on Ruby 2.7, 3.0, and 3.1

### Critical Bug Fixes
- **REST API PUT Requests**: Fixed critical bug where PUT requests were incorrectly sent as POST requests
  - Location: `lib/bddfire/api/rest-api.rb:16`
  - Impact: PUT requests now work correctly

- **Typo in Assertion**: Fixed `have_buttton` typo to `have_button`
  - Location: `lib/bddfire/assertions/assert.rb:19`
  - Impact: Button assertion step now works correctly

- **String Interpolation Bug**: Fixed header setting in headless steps
  - Location: `lib/bddfire/web/headless_steps.rb:39`
  - Changed from single quotes to double quotes for proper variable interpolation
  - Removed underscore prefix from parameter names
  - Impact: Custom headers now work correctly in headless tests

- **Accessibility Step Definitions**: Fixed string interpolation in accessibility steps
  - Location: `lib/bddfire/accessibility/axe.rb:3-8`
  - Impact: Section-specific accessibility checks now work correctly

### Code Quality Improvements

#### Modernized RSpec Syntax
Migrated from deprecated RSpec 2.x syntax to modern RSpec 3.x syntax across entire codebase:
- Changed `.should` to `expect()` syntax
- Changed `should_not` to `expect().not_to`
- Changed `be ==` to `eq`
- Affected files:
  - `lib/bddfire/assertions/assert.rb` (11 instances)
  - `lib/bddfire/api/rest-api.rb` (5 instances)
  - `lib/bddfire/accessibility/axe.rb` (4 instances)

#### Refactored Complex Logic
- Replaced complex if-elsif chains with cleaner case statements
  - Location: `lib/bddfire/api/rest-api.rb:7-18`
  - Added error handling for unsupported request types
  - Improved code readability and maintainability

#### Deprecated Method Replacement
- Replaced deprecated `has_key?` with `key?`
  - Location: `lib/bddfire/api/rest-api.rb:36`
  - Compatible with modern Ruby versions

### Security Improvements
- **HTTPS for Gem Source**: Changed RubyGems source from HTTP to HTTPS
  - Location: `Gemfile:1`
  - Impact: More secure gem installation

### Dependency Updates
- **Replaced Deprecated chromedriver-helper**: Updated to modern `webdrivers` gem (~> 5.0)
  - `chromedriver-helper` was deprecated in 2019
  - `webdrivers` provides automatic driver management for Selenium
  - Impact: Better Chrome/Chromium support with automatic driver updates

### Infrastructure Improvements
- **Travis CI Configuration**: Updated to test against modern Ruby versions
  - Now testing on Ruby 2.7, 3.0, and 3.1
  - Removed outdated Ruby 2.3.0
  - Location: `.travis.yml`

### Minor Fixes
- Fixed typo: "Responce" → "Response" in network traffic logging
  - Location: `lib/bddfire/web/headless_steps.rb:24`
- Fixed typo: "You page" → "Your page" in accessibility message
  - Location: `lib/bddfire/accessibility/axe.rb:34`

### Migration Guide

#### For Gem Users
If you're upgrading from 2.x to 3.0:

1. **Update Ruby Version**: Ensure you're running Ruby 2.7 or higher
   ```bash
   ruby --version  # Should show 2.7.0 or higher
   ```

2. **Update Gemfile**: Update to version 3.0.0
   ```ruby
   gem 'bddfire', '~> 3.0'
   ```

3. **Run bundle update**:
   ```bash
   bundle update bddfire
   ```

4. **Verify Tests**: Run your test suite to ensure compatibility
   ```bash
   bundle exec cucumber
   ```

#### For Contributors
If you're working on the BDDfire codebase:

1. **Use modern RSpec syntax**:
   ```ruby
   # OLD (deprecated)
   page.should have_css('.element')

   # NEW (correct)
   expect(page).to have_css('.element')
   ```

2. **Use case statements for multiple conditions**:
   ```ruby
   # BETTER
   result = case type
            when 'get' then RestClient.get(url)
            when 'post' then RestClient.post(url, payload)
            else raise "Unsupported type: #{type}"
            end
   ```

3. **Use modern Ruby methods**:
   ```ruby
   # OLD
   hash.has_key?(:key)

   # NEW
   hash.key?(:key)
   ```

### Known Issues & Deprecation Notices

- **Poltergeist**: The `poltergeist` gem is still included but should be considered deprecated
  - PhantomJS (underlying driver) is no longer maintained
  - Consider migrating to `puppeteer-ruby` or `selenium-webdriver` with headless Chrome
  - Future versions may remove poltergeist support

### Acknowledgments

This major version update focused on:
- Fixing critical bugs that prevented core functionality
- Modernizing the codebase for Ruby 2.7+ compatibility
- Improving security with HTTPS and updated dependencies
- Enhancing code quality with modern Ruby/RSpec patterns
- Setting foundation for future improvements

---

## [2.0.8] - Previous Release

See git history for changes prior to 3.0.0.

---

## Links
- [Homepage](https://github.com/Shashikant86/bddfire)
- [Issues](https://github.com/Shashikant86/bddfire/issues)
