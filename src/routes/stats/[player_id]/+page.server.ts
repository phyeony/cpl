import { error } from '@sveltejs/kit';
import type { PageServerLoad } from './$types';
import { players } from '$lib/data/players';
// import { supabase } from '$lib/db/supbaseClient';
import type { Player } from '@/types/Player';

export const load: PageServerLoad = async ({ params }) => {
	// const { data, error } = await supabase.from('player').select<'player', Player>();
	// if (error) {
	// 	console.error('Error loading players:', error.message);
	// 	return { players: [] };
	// }
	// console.log(data);
	const player = players.find((p) => p.id === params.player_id);

	if (player) {
		return { player };
	}

	error(404, 'Not found');
};
