# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 51 project files since the last release:
  - code and tests (1)
  - configuration (2)
  - dependencies (16)
  - documentation (2)
  - other (5)
  - workflows (25)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Deprecated

### Removed

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

- Fixed `NameError: uninitialized constant ActiveRecord` when using flag_shih_tzu without ActiveRecord loaded, as documented for outside-Rails usage (e.g. minimal bundles such as the Duel perf harness); bare ActiveRecord references in class methods are now guarded.

### Security

## [1.0.9] - 2026-12-05

- TAG: [v1.0.9][1.0.9t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 30.00% documented

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- [kc] kettle-jem/template: updated 94 project files since the last release:
  - code and tests (2)
  - configuration (1)
  - dependencies (32)
  - documentation (4)
  - other (10)
  - workflows (45)
- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.
- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false` and `Jitujoshi71/soft-fail`) so macOS runner starvation does not turn the Current MRI badge red.

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [1.0.8] - 2026-11-15

- TAG: [v1.0.8][1.0.8t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 30.00% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - dependencies (8)

- [kc] kettle-jem/template: updated 14 project files:
  - code and tests (1)
  - dependencies (3)
  - documentation (1)
  - other (1)
  - workflows (8)

## [1.0.7] - 2026-11-09

- TAG: [v1.0.7][1.0.7t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 30.00% documented

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Changed

- [kc] kettle-jem/prepare: updated 53 project files:
  - configuration (2)
  - dependencies (51)
- [kc] kettle-jem/template: updated 99 project files:
  - code and tests (7)
  - dependencies (8)
  - documentation (6)
  - other (9)
  - workflows (69)

### Fixed

- Declare SQLite support on MRI platforms, including Windows, so the Windows current-Ruby test bundle installs sqlite3.

- Keep SQLite in TruffleRuby bundles because the shared spec helper requires it.

## [1.0.6] - 2026-09-11

- TAG: [v1.0.6][1.0.6t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 30.00% documented

### Changed

- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

- [kc] kettle-jem/prepare: updated 8 project files:
  - dependencies (8)

- [kc] kettle-jem/template: updated 4 project files:
  - code and tests (1)
  - dependencies (2)
  - other (1)

### Fixed

- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.

- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

- Restore the ActiveRecord test dependencies required by the default development bundle.

- Restore README link definitions required by the pre-release Markdown reference validator.

- Restore the ActiveRecord test bundle removed by an earlier template pass.

## [1.0.5] - 2026-07-31

- TAG: [v1.0.5][1.0.5t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 30.00% documented

### Added

- Documentation linting now has its generated `yard-lint` dependency and severity config available in the local bundle.

- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.

- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

- kettle-jem-template-20260729-005 - Gemspec metadata now publishes this
  project's RubyForum tag as `mailing_list_uri`, and support docs link to the
  tagged RubyForum community alongside Discord.

### Changed

- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.

### Fixed

- Root release bundles now include ActiveRecord test support and load
  `kettle/test/rspec`, so `kettle-changelog` can generate coverage during
  release.

- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.

- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.

- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.

- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.

- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so packaged template assets are included
  even when the gemspec is loaded from another working directory.

## [1.0.4] - 2026-07-25

- TAG: [v1.0.4][1.0.4t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 27.78% documented

### Changed

- kettle-jem-template-20260716-002 - Generated gemspec manifests now ship fewer
  repository-only files by default to reduce downstream distro packaging churn.
- kettle-jem-template-20260720-002 - Generated development Gemfiles now use the
  released `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260720-003 - Generated StructuredMerge Git diff driver
  config now uses the installed `smorg-rb` Ruby driver name.
- kettle-jem-template-20260720-005 - Generated README Support & Community rows
  now include a RubyForum help badge.
- kettle-jem-template-20260725-001 - Generated JRuby and TruffleRuby workflow
  files now run when pull request head branches start with `feature/release`,
  so release CI monitoring does not report intentionally skipped engine
  workflows as failures.

- kettle-jem-template-20260725-002 - Generated gemspec templates now include
  `anonymous_loader` as a development dependency, and version specs use it to
  execute generated `version.rb` files for coverage without redefining package
  constants. Managed version specs are removed when `version_gem` is disabled
  or incompatible with the project's runtime Ruby floor.

### Removed

- Removed the stale RVM-based `bin/test.bash` helper.

### Fixed

- Root development bundle now includes the ActiveRecord test harness fragments,
  so `bundle exec kettle-test` can load the suite outside appraisal-specific
  Gemfiles.

## [1.0.3] - 2026-07-02

- TAG: [v1.0.3][1.0.3t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 27.78% documented

### Added

- Added support for JRuby 10.1 and TruffleRuby 34.0.

### Changed

- Retemplated project metadata and CI/development automation with `kettle-jem` v7.0.0.

### Fixed

- Restore root Gemfile ActiveRecord test dependencies so `kettle-test` runs the
  RSpec suite outside appraisal-specific bundles.
- Restore kettle-soup-cover SimpleCov startup so `kettle-test` reports merged
  line and branch coverage from turbo_tests2 workers.
- Package configured license files in gem release file lists.

## [1.0.2] - 2026-06-14

- TAG: [v1.0.2][1.0.2t]
- COVERAGE: 90.75% -- 412/454 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 27.78% documented

### Changed

- Refreshed generated README/package metadata, copyright notices, template
  helper files, documentation custom-domain metadata, CI workflow pins, and
  development dependency floors from the latest `kettle-jem` template.

## [1.0.1] - 2026-06-05

- TAG: [v1.0.1][1.0.1t]
- COVERAGE: 90.95% -- 412/453 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 27.78% documented

### Fixed

- Fixed generated documentation URLs that incorrectly pointed at a monorepo
  `gems/flag_shih_tzu` path.

### Changed

- Raised generated `version_gem` and `appraisal2` dependency floors to
  `version_gem` >= 1.1.10 and `appraisal2` >= 3.0.9.
- Refreshed generated project metadata, support documentation, CI workflows,
  and development dependency floors from the current kettle-jem template.

- Updated the README synopsis to call out v1.0 multi-bit field support.

### Removed

- Removed the legacy Test::Unit suite now that its coverage is represented by
  the RSpec suite.
- Removed obsolete direct development dependencies on `bundler`, `rspec`,
  `rspec_junit_formatter`, `test-unit`, and `wwtd`.

## [1.0.0] - 2026-05-26

- TAG: [v1.0.0][1.0.0t]
- COVERAGE: 90.95% -- 412/453 lines in 3 files
- BRANCH COVERAGE: 76.76% -- 142/185 branches in 3 files
- 27.78% documented

### Added

- Added `table_alias:` support to generated `not_<flag>_condition` SQL helper
  methods, matching the existing alias support for positive flag conditions.
- Added documentation for safely deprecating or removing flags without
  corrupting the meaning of existing bit values.
- Added `flags_as_attributes`, `attributes_with_flags`, and generated
  `<column>_as_attributes` helpers for reading flag bits as boolean attributes.
- Added first-class project metadata, documentation links, funding links, and
  gem signing metadata to the gemspec.
- Added array and hash assignment support to flag column writers, so calls like
  `record.update!(flags: [:warpdrive, :shields])` can set multiple flags
  without magic bit-field integers.
- Added `value_mode:`, `bit_width:`, and `encoder:` options to `has_flags`,
  including built-in `value_mode: :tri_state` storage for flags that can be
  `true`, `false`, or `nil`. This feature was inspired by PR #56 from Shivang
  Yadav.
- Added the `:allow_overwrite` option to `has_flags` for callers that
  intentionally want generated flag methods to replace existing instance
  methods.

### Changed

- **BREAKING**: Changed the default `flag_query_mode` from `:in_list` to
  `:bit_operator` so generated flag SQL remains correct during rolling deploys
  that add and set new flags. Applications that need the legacy query shape can
  set `FlagShihTzu.default_flag_query_mode = :in_list` or pass
  `flag_query_mode: :in_list` to `has_flags`.
- **BREAKING**: Changed flag column validation from opt-out to opt-in at model
  load time. `has_flags` no longer checks the database by default, avoiding
  failures and warnings during setup, migration, seed, asset, and test boot
  tasks. Applications that want the legacy guardrail can set
  `FlagShihTzu.default_check_for_column = true` or pass
  `check_for_column: true` to `has_flags`.
- **BREAKING**: Changed custom FlagShihTzu error classes to inherit from
  `StandardError` instead of `Exception`, so normal `rescue` blocks can handle
  them.
- **BREAKING**: Changed flag column writers to interpret Array values as the
  complete selected flag set and Hash values as partial boolean flag updates.
  Raw integer assignment remains supported.
- Updated project ownership and documentation links from `pboling` to
  `galtzo-floss`.
- Raised the effective minimum installable Ruby version to Ruby 2.2 through
  the new `version_gem` runtime dependency.
- Expanded the maintained compatibility matrix to cover modern Ruby,
  JRuby, TruffleRuby, and ActiveRecord releases through ActiveRecord 8.0.
- Modernized `validates_presence_of_flags` integration for current
  ActiveModel error APIs.

### Removed

- Removed the obsolete Travis CI setup and legacy appraisal files for
  ActiveRecord 2.3 through 5.1.
- Removed Ruby 2.3 and JRuby 9.1 from the tested release matrix.

### Fixed

- Restored project-specific README sections lost during templating, including
  the Alternatives section and the updated RailsBling URL from PR #104.
- Avoided checking out an Active Record connection while quoting generated flag
  SQL identifiers.
- Avoided repeated method redefinition warnings when flags are declared across
  multiple columns.
- Fixed generated negative readers for flag names that are Ruby keywords, such
  as `:end`.
- Normalized generated SQL condition behavior across supported ActiveRecord
  versions, including ActiveRecord 6.0 where-clause AST differences.

### Security

# Version 0.3.23 - NOV.30.2018

* Avoid establishing a database connection unless necessary by Jonathan del Strother

# Version 0.3.22 - SEP.18.2018

* When #selected_flags= passed with nil it clears flag bits, by xpol
  - This makes flag_shih_tzu behave like Rails: converts empty array to nil.

# Version 0.3.21 - SEP.09.2018

* Make required minimum Ruby version explicit: 1.9.3 and up by Peter Boling
* Support Rails 5.2 by Peter Boling
* Add Ruby 2.5 to build, and update/fix build by Peter Boling

# Version 0.3.20 - SEP.08.2018

* Fix generated instance methods. by xpol
* Support Rails 5.1 saved_change by shiro16

# Version 0.3.19 - MAY.15.2017

* Fixed a bug in Rails 5 support.
* Added Rails 5.1 to travis.

# Version 0.3.18 - APR.30.2017

* Switched from Fixnum to Integer for Ruby 2.4 happiness
* Fixed build for all supported Ruby and Rails versions in supported matrix

# Version 0.3.17 - APR.29.2017

* Improved compatibility with Rails 5.0
* Fixed warnings about Fixnums
* Fixed compatibility with SQLlite
* Added Ruby 2.3, and 2.4 to the Travis Matrix
* Removed JRuby 1.7 from the Travis Matrix

# Version 0.3.16 - JAN.16.2017

* Fix complex custom sql queries with multiple references to the column by vegetaras
* Improved documentation and compatibility matrix  by Peter Boling

# Version 0.3.15 - OCT.11.2015

* Fixed testing for all supported environments by Peter Boling
* Testing on Travis: added Ruby jruby-9.0.1.0 by Peter Boling
* Documented compatibility matrix in table in README by Peter Boling

# Version 0.3.14 - OCT.08.2015

* Allow use without ActiveRecord (experimental) by jfcaiceo
* Many net-zero code cleanups to follow Ruby Style Guide
* Improved local testing script rake test:all
* Testing on Travis: added Ruby 1.9.3, 2.1.5, 2.2.3, jruby-1.7.0
* Testing on Travis: removed Ruby 2.1.2

# Version 0.3.13 - MAR.13.2015

* methods for use with form builders like simple_form by Peter Boling

    - chained_flags_with_signature
    - chained_#{colmn}_with_signature
    - as_flag_collection
    - as_#{colmn.singularize}_collection
    - selected_flags=
    - selected_#{colmn}= (already existed)
* Testing on Travis: added Ruby 2.2.1
* Testing on Travis: removed Ruby 1.9.2

# Version 0.3.12 - OCT.01.2014

* Improve testing instructions in readme by Peter Boling
* fix check_flag_column to return false after warn by Peter Boling
* bash script for running complete test suite on Ruby 1.9.3 and Ruby 2.1.2 by Peter Boling
* Improve documentation in readme by trliner
* use aliases to make attribute reader methods more DRY by trliner
* add negative attribute reader and writer methods for improved interoperability with simple_form and formtastic by trliner
* Adds specs for ActiveRecord version 4.1 by Peter Boling
* Use Kernel#warn instead of puts by Peter Boling

# Version 0.3.11 - JUL.09.2014

* Rename some ambigously-named methods mixed into AR::Base by jdelStrother
* Add dynamic ".*_values_for" helpers by atipugin

# Version 0.3.10 - NOV.26.2013

* Can run tests without coverage by specifying NOCOVER=true by Peter Boling
* Improved test coverage by Peter Boling
* Improved documentation by Peter Boling
* Readme converted to Markdown by Peter Boling

# Version 0.3.9 - NOV.25.2013

* Removed runtime dependency on active record and active support by Peter Boling
* Fixed Coveralls Configuration by Peter Boling
* Improved Readme by Peter Boling

# Version 0.3.8 - NOV.24.2013

* Improved Readme / Documentation by Peter Boling
* Added Badges by Peter Boling
* Configured Coveralls by Peter Boling
* Added Code Climate, Coveralls, Gemnasium, and Version Badges by Peter Boling

# Version 0.3.7 - OCT.25.2013

* Change `sql_in_for_flag` to consider values from the range [0, 2 * max - 1] by Blake Thomson

# Version 0.3.6 - AUG.29.2013

* Allow use with any gem manager by Peter Boling
* No need to alter Ruby's load path by Peter Boling

# Version 0.3.5 - AUG.06.2013

* Fix Travis Build & Add Rails 4 by Peter M. Goldstein
* Implemented update_flag! by Peter Boling (see https://github.com/pboling/flag_shih_tzu/issues/27)
  - sets a flag on a record without triggering callbacks or validations
  - optionally syncs the instance with new flag value, by default it does not.
* Update gemspec by Peter Boling

# Version 0.3.4 - JUN.20.2013

* Allow non sequential flag numbers by Thomas Jachmann
* Report correct source location for class_evaled methods. by Sebastian Korfmann
* Implemented chained_flags_with, which allows optimizing the bit search by Tatsuhiko Miyagawa
* [bugfix] flag_options[colmn][:column] is symbol, it causes error undefined method `length' for nil:NilClass by Artem Pisarev
* Validator raises an error if the validated column is not a flags column. by David DIDIER
* Allow multiple include by Peter Goldstein
* fix a deprecation warning in rails4 by Mose
* Add flag_keys convenience method. by Keith Pitty
* [bugfix] Column names provided as symbols fully work now, as they are converted to strings by Peter Boling
* [bugfix issues/28] Since 0.3.0 flags no longer work in a class using an alternative database connection by Peter Boling
* [bugfix issues/7] Breaks db:create rake task by Peter Boling
* convenience methods now have default parameter so `all_flags` works with arity 0. by Peter Boling
* Many more tests, including arity tests by Peter Boling

# Version 0.3.3 - JUN.20.2013

- Does not exist.

# Version 0.3.2 - NOV.06.2012

* Adds skip column check option :check_for_column - from arturaz
* Adds a 'smart' set_flag_sql method which will auto determine the correct column for the given flag - from arturaz
* Changes the behavior of sql_set_for_flag to not use table names in the generated SQL
  - because it didn't actually work before
  - Now there is a test ensuring that the generated SQL can be executed by a real DB
  - This improved sql_set_for_flag underlies the public set_flag_sql method

# Version 0.3.1 - NOV.06.2012

* Adds new methods (for a flag column named 'bar', with many individual flags within) - from ddidier
  - all_bar, selected_bar, select_all_bar, unselect_all_bar, selected_bar=(selected_flags), has_bar?

# Version 0.3.0 - NOV.05.2012 - first version maintained by Peter Boling

* ClassWithHasFlags.set_#{flag_name}_sql # Returns the sql string for setting a flag for use in customized SQL
* ClassWithHasFlags.unset_#{flag_name}_sql # Returns the sql string for unsetting a flag for use in customized SQL
* ClassWithHasFlags.flag_columns # Returns the column_names used by FlagShihTzu as bit fields
* has_flags :strict => true # DuplicateFlagColumnException raised when a single DB column is declared as a flag column twice
* Less verbosity for expected conditions when the DB connection for the class is unavailable.
* Tests for additional features, but does not change any behavior of 0.2.3 / 0.2.4 by default.
* Easily migrate from 0.2.3 and 0.2.4. Goal is no code changes required. Minor version bump to encourage caution.

# Version 0.2.4 - NOV.05.2012 - released last few changes from XING master

* Fix deprecation warning for set_table_name
* Optional bang methods
* Complete Ruby 1.9(\.[^1]) and Rails 3.2.X compatibility

# Version 0.2.3 - last version maintained by XING AG

[Unreleased]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.9...HEAD
[1.0.9]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.8...v1.0.9
[1.0.9t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.9
[1.0.8]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.7...v1.0.8
[1.0.8t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.8
[1.0.7]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.6...v1.0.7
[1.0.7t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.7
[1.0.6]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.5...v1.0.6
[1.0.6t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.6
[1.0.5]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.4...v1.0.5
[1.0.5t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.5
[1.0.4]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.3...v1.0.4
[1.0.4t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.4
[1.0.3]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.2...v1.0.3
[1.0.3t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.3
[1.0.2]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.1...v1.0.2
[1.0.2t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.2
[1.0.1]: https://github.com/galtzo-floss/flag_shih_tzu/compare/v1.0.0...v1.0.1
[1.0.1t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.1
[1.0.0]: https://github.com/galtzo-floss/flag_shih_tzu/compare/baaff102ad48e6c5b4bfb3efb088cec82fa1ddb4...v1.0.0
[1.0.0t]: https://github.com/galtzo-floss/flag_shih_tzu/releases/tag/v1.0.0
