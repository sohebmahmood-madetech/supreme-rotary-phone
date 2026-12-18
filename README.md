# Book Club

A small Rails 8 + JavaScript app for tracking books, authors and reviews. It exists as a realistic,
dependency-heavy test project.

## Stack

**Backend (Ruby 3.4.13, Rails 8.1, SQLite)**

| Gem | Used for |
| --- | --- |
| devise | Sign up / sign in |
| pundit | Authorisation policies (`app/policies`) |
| pagy | Pagination |
| ransack | Search, filtering and sorting |
| friendly_id | Slug URLs (`/books/the-name-of-the-wind`) |
| jbuilder | JSON API (`/api/v1/books`, `/api/v1/stats`) |
| faker | Seed data |
| solid_cache / solid_queue / solid_cable | Rails 8 defaults |
| rspec-rails, factory_bot_rails | Tests |
| rubocop-rails-omakase, brakeman, bundler-audit, annotaterb | Linting, security and schema annotations |

**Frontend (npm + esbuild + Tailwind CSS v4)**

| Package | Used for |
| --- | --- |
| @hotwired/turbo-rails, @hotwired/stimulus | Page navigation and Stimulus controllers |
| chart.js | Dashboard charts |
| axios | Fetching the JSON API |
| lodash-es | Debounced live search, HTML escaping |
| dayjs | Relative times ("3 days ago") |
| tom-select | Searchable author picker on the book form |
| sweetalert2 | Delete confirmation dialogs |
| tailwindcss, esbuild | CSS and JS builds |

## Getting started

```sh
rbenv install 3.4.13   # .ruby-version pins this
bin/setup              # bundle install, npm install, db:prepare, then starts bin/dev
bin/rails db:seed      # 10 users, 25 authors, 80 books, ~230 reviews
```

`bin/dev` runs the Rails server plus esbuild and Tailwind in watch mode. Open http://localhost:3000.

Demo login: `reader@example.com` / `password123`

## Checks

```sh
bundle exec rspec
bin/rubocop
bin/brakeman
npm run build && npm run build:css
```
