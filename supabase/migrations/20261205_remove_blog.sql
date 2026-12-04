BEGIN;

DROP TABLE IF EXISTS public.posts;
DROP FUNCTION IF EXISTS public.set_post_timestamps();

COMMIT;
