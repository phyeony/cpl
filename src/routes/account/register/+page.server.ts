import { supabase } from '$lib/db/supbaseClient';
import type { QueryResult, QueryData, QueryError } from '@supabase/supabase-js';
import type { PlayerAttributes } from '@lib/types/Player';
import { playerWithClubNameQueryWhereNameIncludes } from '@lib/queries/player';
import { redirect } from '@sveltejs/kit';
export async function load({ parent }) {
	redirect(303, 'signup');
	const { session } = await parent();
	console.log('Session from parent load:', session);
	if (!session) {
		console.error('No session found');
		redirect(303, '/');
	}

	const user = session?.user;

	const { data, error } = await playerWithClubNameQueryWhereNameIncludes(
		user.user_metadata.full_name
	);
	if (error) {
		console.error('Error loading players:', error.message);
		return { players: [] };
	}
	const ratedPlayers = data.map((player) => {
		const playerAttributes = player.attributes as PlayerAttributes;
		return {
			...player,
			overallRating: playerAttributes
				? Math.round(
						(playerAttributes.pace +
							playerAttributes.shooting +
							playerAttributes.passing +
							playerAttributes.dribbling +
							playerAttributes.defending +
							playerAttributes.physical +
							playerAttributes.stamina) /
							7
					)
				: 0
		};
	});

	return { players: ratedPlayers };
}
