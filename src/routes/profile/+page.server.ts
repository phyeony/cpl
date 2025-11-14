import { error, redirect } from '@sveltejs/kit';
import type { PageServerLoad } from './$types';
import { getPlayerWithClubNameByKakaoId } from '@lib/queries/player';

export const load: PageServerLoad = async ({ parent }) => {
	const { session } = await parent();

	if (!session) {
		// It's already handled in hooks.server.ts...
		redirect(401, '/account/signin');
	}
	const user = session.user;

	console.log('User in profile page load:', user);

	const { data: player, error: queryError } = await getPlayerWithClubNameByKakaoId(
		user?.id as string
	);

	if (!player) {
		// new user, redirect to signup page
		console.log('new user, redirect to signup');
		redirect(303, `/account/signup`);
	}

	if (queryError || !player) {
		error(404, { message: '해당 선수가 없습니다.' });
	}

	return { player };
};
