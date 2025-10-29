import type { Player } from '@/types/Player';
import { players } from '$lib/data/players';
export async function load() {
	// const ratedPlayers = players.map((player) => ({
	// 	...player,
	// 	overallRating: player.attributes
	// 		? Math.round(
	// 				(player.attributes.pace +
	// 					player.attributes.shooting +
	// 					player.attributes.passing +
	// 					player.attributes.dribbling +
	// 					player.attributes.defending +
	// 					player.attributes.physical +
	// 					player.attributes.stamina) /
	// 					7
	// 			)
	// 		: 0
	// }));
	// const sortPlayers = ratedPlayers.sort((a, b) => b.overallRating - a.overallRating);
	// sortPlayers.forEach((player, index) => {
	// 	player.ranks = index + 1;
	// });
	// console.log(sortPlayers);
	// return {
	// 	players: sortPlayers
	// };

	return { players };
}
