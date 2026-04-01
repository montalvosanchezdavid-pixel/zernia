// ═══════════════════════════════════════════════════════
//  CONFIGURACIÓN DE SUPABASE — Reino de Zernia
//  ► Reemplaza SUPABASE_URL y SUPABASE_ANON_KEY con los
//    valores de tu proyecto en https://supabase.com
// ═══════════════════════════════════════════════════════

const SUPABASE_URL  = 'https://mkapozpslupyhmzwwosc.supabase.co';
const SUPABASE_ANON = 'sb_publishable_5HwncZanL307LJCRZO9Mww_fEYVs9mU';

const _supabase = supabase.createClient(SUPABASE_URL, SUPABASE_ANON);

// ── Auth helpers ──────────────────────────────────────

async function getCurrentUser() {
  const { data: { user } } = await _supabase.auth.getUser();
  return user;
}

async function getProfile(userId) {
  const { data, error } = await _supabase
    .from('profiles')
    .select('*')
    .eq('id', userId)
    .single();
  return error ? null : data;
}

async function requireAuth(redirectTo = 'login.html') {
  const user = await getCurrentUser();
  if (!user) { window.location.href = redirectTo; return null; }
  const profile = await getProfile(user.id);
  if (!profile) { window.location.href = redirectTo; return null; }
  return { user, profile };
}

async function requireAdmin(redirectTo = 'portal.html') {
  const session = await requireAuth();
  if (!session) return null;
  if (!['developer','moderador'].includes(session.profile.rango)) {
    window.location.href = redirectTo; return null;
  }
  return session;
}
