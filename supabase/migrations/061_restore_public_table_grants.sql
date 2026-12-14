-- Restore standard Supabase table and sequence grants on the public schema
-- (needed when a fresh hosted project has no table privileges granted for
-- tables created via `supabase db push`).
GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;

GRANT ALL ON ALL TABLES IN SCHEMA public TO anon, authenticated, service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO anon, authenticated, service_role;

-- Preserve column-level UPDATE restriction on notifications (migration 027)
REVOKE UPDATE ON TABLE public.notifications FROM anon, authenticated;
GRANT UPDATE (read_at) ON TABLE public.notifications TO authenticated;

-- Preserve service_role-only restriction on pending_message_statuses (migration 054)
REVOKE ALL ON TABLE public.pending_message_statuses FROM anon, authenticated;

-- Ensure future tables/sequences created by postgres inherit standard grants
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  GRANT ALL ON TABLES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  GRANT ALL ON SEQUENCES TO anon, authenticated, service_role;
