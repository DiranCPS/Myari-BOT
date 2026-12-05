# Supabase data cleanup

The current website no longer uses Supabase Auth or the editor allowlist. The blog UI has been removed.

If you still want to permanently delete the old blog data, run [`migrations/20261205_remove_blog.sql`](./migrations/20261205_remove_blog.sql) once in the old Supabase project's SQL Editor. This permanently drops the old `public.posts` table and its timestamp function. This cleanup is optional for the current website.
