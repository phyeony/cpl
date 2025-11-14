import type { MergeDeep } from 'type-fest';
import type { Database as DatabaseGenerated } from './database.generated.types';
import type { PlayerAttributes } from '@lib/types/Player';

export type * from './database.generated.types';
// Override the type for a specific column in a view:
export type Database = MergeDeep<
	DatabaseGenerated,
	{
		public: {
			Tables: {
				player: {
					Row: {
						rank: number | null; // For now, rank is computed in server code
						attributes: PlayerAttributes | null;
						best_foot: 'left' | 'right' | 'both' | null;
						overallRating: number | null;
					};
				};
			};
		};
	}
>;
