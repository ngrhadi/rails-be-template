# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version
3.3.3

* System dependencies
- PostgreSQL
- Redis
- Bundler (`gem install bundler`)

* Configuration
1. Copy `.env.example` to `.env` and install depedency:
```bash
cp .env.example .env

bundle install
```

2. Migrate latest
```bash
rails db:create
rails db:migrate
```

3. running server
```bash
rails s
```

* Database creation

* Database initialization

* How to run the test suite
```bash
rails test
```

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
