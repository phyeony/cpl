import { redirect } from '@sveltejs/kit';
import type { Actions } from './$types';
import { error } from '@sveltejs/kit';
import type { PageServerLoad } from './$types';

export const actions: Actions = {
	login: async ({ url, request, locals: { supabase } }) => {
		console.log('LOGIN ACITON CALLED>....', request);

		const invitationCode = url.searchParams.get('code');
		console.log('IN login action, invitation code:', invitationCode, url);
		const { data, error } = await supabase.auth.signInWithOAuth({
			provider: 'kakao',
			options: {
				redirectTo: `http://localhost:5173/auth/callback${invitationCode && `?invitation_code=${invitationCode}`}`
			}
		});
		console.log('DATA', data);
		if (error) {
			console.error(error);
			redirect(303, '/auth/error');
		}
		if (data.url) {
			// TODO: Don't know what redirect status is
			console.log('REDIRECTING TO:', data.url);
			redirect(303, data.url); // use the redirect API for your server framework
		}
		return;
	}
};
