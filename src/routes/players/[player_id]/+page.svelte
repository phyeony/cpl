<script lang="ts">
	import * as Avatar from '$lib/components/ui/avatar/index.js';
	import PlayerRadarChart from '$lib/components/ui/chart/player-radar-chart.svelte';
	import type { PageData } from './$types';
	import { displayBestFoot } from '$lib/player-utils';
	import PlayerCard from '$lib/components/ui/player-card/index.svelte';

	let { data }: { data: PageData } = $props();
	const { player } = data;

	// Import all player images statically using Vite's glob import
	// This creates a record of all images in the assets folder
	// const playerImages: Record<string, any> = import.meta.glob(
	// 	'$lib/assets/playerImage/*.{png,jpg,jpeg,webp}',
	// 	{
	// 		eager: true,
	// 		query: '?enhanced',
	// 		import: 'default'
	// 	}
	// );
	// console.log('Player Images:', playerImages);
	// Dynamically select the image based on player name
	// Find the path that includes the player's name
	// console.log(player.name, player.id);
	// const playerImagePath = Object.keys(playerImages).find((path) => {
	// 	console.log('PATH', path, path.includes('김영섭'));
	// 	return path.includes('김영섭') || path.includes(player.id);
	// });
	// console.log('Player Image Path:', playerImagePath);
	// // Get the actual image module
	// const playerImage = playerImagePath ? (playerImages[playerImagePath] as any) : null;
</script>

<div class="container">
	<div class="mb-6 rounded-lg border border-zinc-700 bg-zinc-900 p-6">
		<div class="flex flex-wrap">
			<div>
				<PlayerCard {player} />
				<div class="pl-10 text-lg">
					<p class="font-semibold text-zinc-300">
						소속팀: <span class="text-white">{player.club?.name ?? '미등록'}</span>
					</p>
					<p class="font-semibold text-zinc-300">
						주발: <span class="text-white">{displayBestFoot(player.best_foot)}</span>
					</p>
				</div>
			</div>

			<div class="flex-2">
				<PlayerRadarChart attributes={player.attributes} />
			</div>
		</div>
	</div>
</div>
