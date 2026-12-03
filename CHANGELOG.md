# Changelog

## Unreleased

## [5.0.0] - 2026-12-03

### Breaking changes
- In `CampactUserService::Session`, the `#has_soft_login_session?` and `#has_hard_login_session?` methods have been removed.

### Features
- `CampactUserService::Session` now has `#logged_in?`, indicating whether the session was found.

## [4.3.4] - 2026-11-16

### Dependency updates
- Allow json 3.x

## [4.3.3] - 2026-04-22
- Switch to Basic Auth from TOTP auth

## [4.3.2] - 2026-02-09

### Dependency updates
- Fix homepage link in Gempsec
- Require MFA for publishing
- Update required ruby version in Gemspec

## [4.3.1] - 2026-02-09

### Dependency updates
- Add rake to development dependency in Gemspec

## [4.3.0] - 2026-02-09

### Dependency updates
- Updated Ruby to 4.0.2
- Replace Juweiler dependency with Bundler's built-in gem tasks
