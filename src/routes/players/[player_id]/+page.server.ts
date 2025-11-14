import { error } from '@sveltejs/kit';
import type { PageServerLoad } from './$types';
import { supabase } from '$lib/db/supbaseClient';

export const load: PageServerLoad = async ({ params }) => {
	const { data: player, error: queryError } = await supabase
		.from('player')
		.select('*, club(name)')
		.eq('id', +params.player_id)
		.single();

	if (queryError || !player) {
		error(404, { message: '해당 선수가 없습니다.' });
	}

	return { player };
};
