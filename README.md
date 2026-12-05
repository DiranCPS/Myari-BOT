# Myari-BOT Website

Static homepage for the MyariBot Discord service.

## Blog removal

The blog UI and post editor have been removed. To permanently delete all existing published posts and drafts from the old Supabase project, run [`supabase/migrations/20261205_remove_blog.sql`](./supabase/migrations/20261205_remove_blog.sql) once in its SQL Editor. This drops the `public.posts` table and its post timestamp function.

## Bot invitation

The homepage has no Discord login or Supabase Auth dependency. Both invitation buttons link directly to Discord's bot authorization page, so visitors can add the bot without signing in to the website. The header donation button opens the Creams place on CTEE in a new tab.
