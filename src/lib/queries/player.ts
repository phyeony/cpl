// TODO: Verify whether this is a good idea and it's only used in server.
//import { supabase } from '$lib/db/supbaseClient';
import { supabaseServer } from '@lib/db/supabaseServerClient';

const playerWithClubNameQuery = supabaseServer.from('player').select('*, club(name)');

const playerWithClubNameQueryWhereNameIncludes = (nameSubstring: string) => {
	return supabaseServer.from('player').select('*, club(name)').like('name', `%${nameSubstring}%`);
};

const getPlayerIdByKakaoId = (kakaoId: string) =>
	supabaseServer.from('player').select('id').eq('kakao_id', kakaoId).single();

const getPlayerIdByInvitationCode = (invitationCode: string) =>
	supabaseServer.from('player').select('id').eq('invitation_code', invitationCode).single();

const getPlayerWithClubNameByKakaoId = (kakaoId: string) =>
	supabaseServer.from('player').select('*, club(name)').eq('kakao_id', kakaoId).single();

export {
	playerWithClubNameQuery,
	playerWithClubNameQueryWhereNameIncludes,
	getPlayerIdByInvitationCode,
	getPlayerIdByKakaoId,
	getPlayerWithClubNameByKakaoId
};
