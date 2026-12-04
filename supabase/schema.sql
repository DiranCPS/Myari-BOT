CREATE TABLE IF NOT EXISTS public.site_allowed_discord_users (
    discord_user_id TEXT PRIMARY KEY
        CHECK (discord_user_id ~ '^[0-9]+$')
);

INSERT INTO public.site_allowed_discord_users (discord_user_id)
VALUES
    ('1230101255045513228'),
    ('1462059321860034593'),
    ('1501946308729245952')
ON CONFLICT (discord_user_id) DO NOTHING;

REVOKE ALL ON public.site_allowed_discord_users FROM anon, authenticated;

CREATE OR REPLACE FUNCTION public.is_site_editor()
RETURNS BOOLEAN
LANGUAGE SQL
STABLE
SECURITY DEFINER
SET search_path = pg_catalog, public, auth
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM auth.identities AS discord_identity
        JOIN public.site_allowed_discord_users AS allowed
          ON allowed.discord_user_id = discord_identity.provider_id
        WHERE discord_identity.user_id = (SELECT auth.uid())
          AND discord_identity.provider = 'discord'
    );
$$;

REVOKE ALL ON FUNCTION public.is_site_editor() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.is_site_editor() TO anon, authenticated;

GRANT USAGE ON SCHEMA public TO anon, authenticated;
