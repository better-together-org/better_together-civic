# better_together-civic

Civic and electoral features for [Better Together Community Engine](https://github.com/better-together-org/community-engine-rails): offices and mandates, parties, elections and public meetings.

Most Community Engine hosts do not need these, so they live here instead of in core.

**Status:** scaffold. The engine, test setup and tooling are in place; no civic features have moved in yet.

![How the pieces fit](docs/diagrams/exports/png/civic_architecture.png)

## Setup

```ruby
# Gemfile
gem 'better_together-civic', github: 'better-together-org/better_together-civic'
```

The gem's migrations run in place. To copy them into the host instead: `bin/rails better_together_civic:install:migrations`.

## Development

First run:

```bash
bin/dc build test
bin/dc-setup                       # Community Engine's schema, then this gem's migrations
```

| Command | What it does |
|---|---|
| `bin/dc-ci` | Run the specs in the container |
| `bin/dc-run bundle exec rubocop` | Style check |
| `bin/docs_screenshots` | Generate documentation screenshots from `spec/docs_screenshots` |
| `bin/render_diagrams` | Render `docs/diagrams/source` to PNG and SVG |
| `bin/check_diagrams` | Fail if committed diagram exports are stale |
| `bin/dc up -d` | Run the dummy app on port 3410 |

The dummy app: `bin/dc-run-dummy bin/rails dummy:prepare dummy:seed`, then `bin/dc up -d`.

## Community Engine pin

`CE_REF` in the `Gemfile` pins one Community Engine commit. To move it, update it, copy any `Gemfile` change from CE at that commit, run `bundle lock` and commit both files. The `CE pin check` workflow runs the specs against CE `main` every week.

## Rules for features

- Migrations use `create_bt_table` and are safe to run on a partly migrated database.
- Views ship with screenshot specs (desktop and mobile) and stable DOM ids covered in `spec/dom_contracts`.
- Models and tables ship with a Mermaid diagram.
- Anything that changes who can see or do something ships with its access rules written down and tested.

## Releases

Released separately from Community Engine. Set the version in `lib/better_together/civic/version.rb`, update `CHANGELOG.md`, and push a matching tag (`v0.1.0`).

## License

LGPL-3.0-or-later
