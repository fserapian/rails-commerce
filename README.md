# Rails Commerce

Rails Commerce is a polished, beginner-friendly ecommerce learning app built with Ruby on Rails, Hotwire, Turbo, Stimulus, Tailwind CSS, and SQLite.

The app demonstrates a clean Rails MVC storefront with a session-backed shopping cart, responsive product pages, Turbo-powered cart updates, and a small Stimulus mini-cart drawer interaction.

## Features

- Product listing page with responsive ecommerce cards
- Product detail pages with larger imagery, descriptions, pricing, and inventory
- Session-backed cart with add, update quantity, remove, subtotal, and total
- Turbo Stream updates for cart count, cart contents, totals, and flash messages
- Stimulus mini-cart drawer for lightweight frontend UI behavior
- Tailwind CSS styling with a modern, premium storefront feel
- Empty cart state and basic flash messaging
- Seed data for 8 realistic apparel products

## Tech Stack

- Ruby on Rails 8.1
- SQLite
- Hotwire / Turbo
- Stimulus
- Tailwind CSS
- Import maps

## Getting Started

Install dependencies:

```sh
mise exec ruby -- bundle install
```

Set up the database and seed the catalog:

```sh
mise exec ruby -- bin/rails db:setup
```

Run the development server:

```sh
mise exec ruby -- bin/rails server
```

Then open:

```text
http://127.0.0.1:3000
```

If port `3000` is already in use, run Rails on another port:

```sh
mise exec ruby -- bin/rails server -p 3001
```

## Useful Commands

Run the test suite:

```sh
mise exec ruby -- bin/rails test
```

Rebuild Tailwind CSS:

```sh
mise exec ruby -- bin/rails tailwindcss:build
```

Reset local data:

```sh
mise exec ruby -- bin/rails db:reset
```

## Project Structure

- `app/models/product.rb` defines catalog products and inventory helpers.
- `app/models/cart.rb` contains the session-backed cart object.
- `app/controllers/products_controller.rb` serves storefront pages.
- `app/controllers/cart_items_controller.rb` handles add, update, and remove actions.
- `app/views/products/` contains the catalog and product detail UI.
- `app/views/carts/` contains the cart page, cart rows, totals, count, drawer, and Turbo Stream updates.
- `app/javascript/controllers/cart_drawer_controller.js` controls the mini-cart drawer.
- `db/seeds.rb` creates the sample apparel catalog.

## Learning Goals

This app is intentionally simple and idiomatic. It is designed to help you learn how Rails models, controllers, views, sessions, Turbo Streams, Stimulus controllers, and Tailwind styling fit together in a real ecommerce workflow without adding payment, authentication, or admin complexity too early.
