# Convention over Configuration

Convention over Configuration is a software design paradigm that reduces the number of decisions developers must make. It provides sensible defaults while preserving flexibility.

Developers only need to specify unconventional or application-specific behavior. If they follow the framework's conventions, they do not need to duplicate that configuration in boilerplate code.

## Example

If a Rails application has a model named `Sales`, Rails assumes the corresponding database table is named `sales` by default.

```ruby
class Sale < ApplicationRecord
end
```

The conventional mapping is:

```text
Model: Sale
Table: sales
```

Only configurations that differ from the convention need to be specified. For example:

```ruby
class ProductSale < ApplicationRecord
  self.table_name = "product_sales"
end
```

## Convention over Configuration in Ruby on Rails

Ruby on Rails uses Convention over Configuration as a core principle. Rails provides sensible defaults for project structure and application behavior, allowing developers to focus on application logic instead of repetitive configuration.

Rails follows widely accepted conventions, including:

- Project directory structure
- Naming conventions
- RESTful routing
- Database migrations
- Associations
- Asset organization

## Directory structure

Rails expects an application to follow a standard project layout:

```text
app/models/
app/controllers/
app/views/
app/assets/
config/routes.rb
db/migrate/
lib/
vendor/
```

When files are placed in the conventional directories and follow naming rules, Rails can locate models, controllers, views, and routes without a separate registration step.

Example:

```text
app/models/user.rb       -> User
app/controllers/users_controller.rb -> UsersController
app/views/users/index.html.erb -> index view
```

## Naming conventions

Rails uses these common naming rules:

| Element | Convention | Example |
|---|---|---|
| Model | Singular and capitalized | `User` |
| Database table | Plural | `users` |
| Controller | Plural and suffixed with `Controller` | `UsersController` |
| Controller file | Snake case | `users_controller.rb` |
| View directories | Match the controller name | `app/views/users/` |
| Primary key | `id` | `id` |
| Foreign key | Singular model name plus `_id` | `user_id` |

Example model:

```ruby
class User < ApplicationRecord
end
```

Example controller:

```ruby
class UsersController < ApplicationController
  def index
    @users = User.all
  end
end
```

Rails assumes the `UsersController#index` action is associated with the `app/views/users/index.html.erb` view unless the controller explicitly renders or redirects somewhere else.

## Associations

Rails associations infer foreign keys and join tables from names.

```ruby
class User < ApplicationRecord
  has_many :orders
end

class Order < ApplicationRecord
  belongs_to :user
end
```

Rails conventionally expects:

- `users` table
- `orders` table
- `orders.user_id` foreign key

This can be specified explicitly when names differ:

```ruby
class Order < ApplicationRecord
  belongs_to :customer, class_name: "User", foreign_key: "customer_id"
end
```

## RESTful routes

Rails uses RESTful routing conventions to map HTTP methods and URLs to controller actions.

| HTTP method | Path | Controller action |
|---|---|---|
| `GET` | `/users` | `index` |
| `GET` | `/users/new` | `new` |
| `POST` | `/users` | `create` |
| `GET` | `/users/:id` | `show` |
| `GET` | `/users/:id/edit` | `edit` |
| `PATCH`/`PUT` | `/users/:id` | `update` |
| `DELETE` | `/users/:id` | `destroy` |

```ruby
# config/routes.rb
Rails.application.routes.draw do
  resources :users
end
```

This single declaration creates conventional routes for listing, creating, viewing, editing, and deleting users.

## Database migrations

Rails migrations follow conventions for schema changes:

```ruby
class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.timestamps
    end
  end
end
```

Conventional values include:

- `id` as the primary key
- Table names based on plural model names
- `{singular_model}_id` for foreign keys
- `created_at` and `updated_at` for timestamps

When a relationship uses a non-standard name, specify it explicitly:

```ruby
create_table :orders do |t|
  t.references :customer, null: false, foreign_key: { to_table: :users }
end
```

## Asset organization

Rails expects assets to be organized according to the application asset convention:

```text
app/assets/
lib/assets/
vendor/assets/
```

Typical files include:

- JavaScript
- CSS
- Images
- Fonts
- JavaScript frameworks and libraries

Exact asset behavior depends on the Rails version and asset pipeline configuration.

## Advantages

- Less repetitive configuration
- Faster application setup
- Consistent project structure
- Easier onboarding
- Less boilerplate code
- Shared conventions across Rails applications

## Limitations

Convention over Configuration does not mean configuration is prohibited.

It means Rails provides defaults and allows them to be overridden when an application has different requirements.

For example:

- Use `self.table_name` for a custom table name.
- Use `class_name` and `foreign_key` for a custom association.
- Use explicit routes when default RESTful routes are not suitable.
- Use `primary_key:` when an entity does not use `id`.
- Organize assets differently with a custom pipeline or bundler configuration.

## Convention versus explicit configuration

```ruby
# Conventional
class User < ApplicationRecord
  has_many :orders
end
```

```ruby
# Explicit because it differs from the convention
class User < ApplicationRecord
  has_many :purchases,
           class_name: "Order",
           foreign_key: "customer_id"
end
```

## Key rule

> Follow Rails conventions when possible, and override them explicitly only when the application's domain requires it.
