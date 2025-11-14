import { redirect } from '@sveltejs/kit';
import { getPlayerIdByKakaoId } from '@lib/queries/player.js';
import { supabaseServer } from '@lib/db/supabaseServerClient.js';
export const GET = async (event) => {
	const {
		url,
		locals: { supabase }
	} = event;
	// console.log('HELLO CALLBACK, EVENT:', event);
	console.log('URL in callback:', url);
	const code = url.searchParams.get('code') as string;
	const next = url.searchParams.get('next') ?? '/';
	const invitationCode = url.searchParams.get('invitation_code');

	if (code) {
		const { data: kakaoSignInData, error } = await supabase.auth.exchangeCodeForSession(code);
		if (!error) {
			// check whether it's a new user
			const { data: playerId } = await getPlayerIdByKakaoId(kakaoSignInData.user?.id as string);

			if (!playerId) {
				// new user, redirect to registration page
				console.log('new user, redirect to registration', kakaoSignInData);
				console.log('invitation code:', invitationCode);
				if (invitationCode) {
					// link player with invitation code
					const { data, error } = await supabaseServer
						.from('player')
						.update({
							kakao_id: kakaoSignInData.user.id,
							image_url: kakaoSignInData.user.user_metadata.avatar_url
						})
						.eq('invitation_code', invitationCode);
					if (error) {
						console.error('Error linking player with Kakao account:', error);
						redirect(303, `/auth/error`);
					} else {
						console.log('Successfully linked player with Kakao account:', data);
						// redirect to profile page after successful linking
						redirect(303, `/profile`);
					}
				} else {
					// otherwise, just redirect to sign in page
					redirect(303, `/account/signup`);
				}
			}

			console.log('next url:', next, next.slice(1));
			redirect(303, `/profile`);
		}
		if (error) {
			console.log('Auth code exchange error:', error);
		}
	}

	// return the user to an error page with instructions
	redirect(303, '/auth/auth-code-error');
};
