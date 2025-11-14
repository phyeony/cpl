import type { QueryData } from '@supabase/supabase-js';
import { playerWithClubNameQuery } from '$lib/queries/player';

// Export the inferred type for use in other modules
type PlayerWithClubName = QueryData<typeof playerWithClubNameQuery>;
// You can also export individual player type if needed
export type PlayerWithClub = PlayerWithClubName[number];
