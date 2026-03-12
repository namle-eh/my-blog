# My Blog pet project

## 1. Setup

Create new application

```bash
rails new Blog —database=postgresql
```

Create new DB

```bash
rails db:create
```

Generate Blog model

```bash
rails generate model Blog title:string content:string
```

Add relationship User have many Blogs

```bash
rails generate migration AddUserToBlog user:references
```

Create Comment

```bash
rails generate model Comment content:string
```

Add relationship to Comment

```bash
rails generate migration AddBlogToComment blog:references
rails generate migration AddUserToComment user:references
```

Run migration

```bash
rails db:migrate
```

**Authentication**

Install devise

```bash
bundle add devise
```

Generate User model with Devise authentication

```bash
rails generate devise User
```

Install Devise

```bash
rails generate devise:install
```

## 2. Coding

**Make sign_in API return token rather than redirect page**

Add devise-jwt

```bash
bundle add devise-jwt
```

Default behavior SessionController

```bash
respond_with resource, location: after_sign_in_path_for(resource)
-> always redirect to HTML page with 303 status
```

Want to get JWT token → customer SessionController for return token directly

```bash
class SessionsController < Devise::SessionsController
  respond_to :json

  private

	# override to customize the response after sign in
  def respond_with(resource, _opts = {})
    render json: { user: resource }, status: :ok
  end

  def respond_to_on_destroy
    render json: { message: "Logged out" }, status: :ok
  end
end

```

**Add authentication for APIs**

Define for each controller (eg. blogs_controller)

```bash
before_action :authenticate_user!
```

**Routing**

```bash
resources :users, only: [ :create ]
#customer controller
devise_for :users, controllers: { sessions: "sessions" }
#define routes for blogs and nested routes for comment
resources :blogs, only: [ :index, :create ] do
  resources :comments, only: [ :create ]
end
```

**Syntax**

```bash
!: throw error and app crash
@current_user: instance variable, can access by other methods in the same controller
return: last line
```
