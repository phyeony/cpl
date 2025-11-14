import type { PlayerAttributes } from '@lib/types/Player';
import { playerWithClubNameQuery } from '@lib/queries/player';

export async function load() {
	const { data, error } = await playerWithClubNameQuery;
	if (error) {
		console.error('Error loading players:', error.message);
		return { players: [] };
	}

	// const players: PlayerWithClubName = data;

	// TODO: Improve this by moving the logic to sql.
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
	const sortPlayers = ratedPlayers.sort((a, b) => b.overallRating - a.overallRating);
	sortPlayers.forEach((player, index) => {
		player.rank = index + 1;
	});
	console.log(sortPlayers);
	return {
		players: sortPlayers
	};

	// return { players: data };
}
