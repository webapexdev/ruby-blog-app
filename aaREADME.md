# Blog App (Rails) - Patch files

This archive contains the application files for a simple Blog backend (Posts + Comments)
designed to be *dropped into an existing Rails application* created with:

    rails new blog_app --database=postgresql

## How to apply this patch (recommended)

1. Extract the contents of this ZIP into your Rails project root (overwrite the files when prompted).
2. In the project root, run:

    bundle install
    rails db:migrate
    rails server

3. Visit http://localhost:3000 and you should see the Posts index.

## Notes
- The migrations are timestamped with placeholder dates (2025-01-01...); if you already have migrations, rename timestamps so they don't conflict.
- This patch assumes you already configured `config/database.yml` with your PostgreSQL credentials.
- If you prefer JSON APIs only, you can modify the controllers to render JSON.

## Support
If something fails, copy the terminal output and paste it back into the chat; I'll help debug.
