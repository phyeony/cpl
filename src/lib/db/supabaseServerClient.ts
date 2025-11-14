import { createClient } from '@supabase/supabase-js';
import { SUPABASE_URL, SUPABASE_SECRET_KEY } from '$env/static/private';
import type { Database } from '@/database.types';

export const supabaseServer = createClient<Database>(SUPABASE_URL, SUPABASE_SECRET_KEY);
