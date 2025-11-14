import type { Player } from '@lib/types/Player';
import { players } from '$lib/data/players';
export async function load() {
	const clubs: Record<string, Player[]> = {};
	players.forEach((player: Player) => {
		const playerClub = player.club as keyof typeof clubs;
		if (clubs[playerClub]) {
			clubs[playerClub].push(player);
		} else {
			clubs[playerClub] = [player];
		}
	});
	return { clubs };
}
