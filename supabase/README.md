# Supabase authentication setup

The homepage uses Supabase Auth with Discord OAuth to protect the bot invite link. The blog and its post database have been removed.

1. Create a Supabase project and run [`schema.sql`](./schema.sql) in the SQL Editor. It creates the Discord editor allowlist and the `is_site_editor()` access check.
2. Set the project URL and publishable key in `supabase-config.js`. The publishable key is intended for browser use; never place a service-role key in the website.
3. Enable Discord under **Authentication → Providers**. Register Supabase's callback URL in the Discord application and configure the provider's client ID and secret in Supabase.
4. Set the Supabase Site URL to `https://myaribot.mcv.kr/` and allow that URL under **Authentication → URL Configuration → Redirect URLs**.
5. To remove existing blog content and its database table, run [`migrations/20261205_remove_blog.sql`](./migrations/20261205_remove_blog.sql) once in the SQL Editor. This permanently deletes published posts and drafts.

Only Discord IDs listed in `site_allowed_discord_users` can unlock the homepage invite flow.
