import { createClient } from '@supabase/supabase-js';
import { SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY } from '$env/static/private';
import type { Database } from '@/database.types';

console.log('URL', SUPABASE_URL, 'KEY', SUPABASE_PUBLISHABLE_KEY);
export const supabase = createClient<Database>(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY);
