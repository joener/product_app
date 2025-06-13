# Cash Register Application

A Ruby on Rails application implementing a flexible cash register system with special pricing rules.

## Features

- **Product Management**: Three products (Green Tea, Strawberries, Coffee) with configurable pricing
- **Shopping Cart**: Add/remove items with persistent session storage
- **Flexible Pricing Rules**:
  - **Green Tea (GR1)**: Buy-one-get-one-free
  - **Strawberries (SR1)**: €4.50 each when buying 3 or more (normally €5.00)
  - **Coffee (CF1)**: 2/3 of original price when buying 3 or more
- **Web Interface**: Simple, functional interface for easy interaction
- **Test Coverage**: Comprehensive RSpec test suite

## Requirements

- Ruby 3.1.0+
- Rails 8
- PostgreSQL

## Setup

1. **Clone and Setup**:
   ```bash
   git clone <repository-url>
   cd cash_register
   bundle install
   ```

2. **Database Setup**:
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

3. **Run Application**:
   ```bash
   rails server
   ```

4. **Visit**: `http://localhost:3000`

## Testing

Run the complete test suite:
```bash
bundle exec rspec
```

Run specific test files:
```bash
bundle exec rspec spec/models/
bundle exec rspec spec/services/
bundle exec rspec spec/controllers/
```
