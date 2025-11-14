<script lang="ts">
	import { Separator } from '$lib/components/ui/separator/index.js';

	import { CLUB } from '@lib/data/players.js';
	import { Button } from '$lib/components/ui/button/index.js';
	import PlayerCard from '$lib/components/ui/player-card/in-field.svelte';

	let { data } = $props();
	const { clubs } = data;
	console.log('CLUBS:', clubs);
	let selectedClub = $state(CLUB.FC_AHN);

	function onClickClub(club: CLUB) {
		selectedClub = club;
		console.log(selectedClub);
	}

	// Get players for selected club
	const selectedPlayers = $derived(clubs[selectedClub] || []);

	// Sort by overall rating and take top 10
	const topPlayers = $derived(selectedPlayers.sort((a, b) => b.overallRating - a.overallRating));

	// Distribute players into formation (4-4-4 or 4-5-4)
	const formation = $derived.by(() => {
		console.log('TOP PLAYERS IN FORMATION:', topPlayers);
		const count = topPlayers.length;
		if (count === 12) {
			return {
				top: topPlayers.slice(0, 4),
				middle: topPlayers.slice(4, 8),
				bottom: topPlayers.slice(8, 12)
			};
		} else if (count >= 12) {
			console.log('DISTRIBUTING 4-5-4 FORMATION');
			return {
				top: topPlayers.slice(0, 4),
				middle: topPlayers.slice(4, 9),
				bottom: topPlayers.slice(9, 13)
			};
		} else {
			// For fewer players, distribute as evenly as possible
			const perRow = Math.ceil(count / 3);
			return {
				top: topPlayers.slice(0, perRow),
				middle: topPlayers.slice(perRow, perRow * 2),
				bottom: topPlayers.slice(perRow * 2)
			};
		}
	});
</script>

<div class="space-y-2">
	<div class="ml-2 flex h-5 flex-wrap items-center space-x-2 text-sm text-white">
		<Button
			class="mr-0.5 px-1 sm:mx-1 sm:px-3"
			size="sm"
			variant={selectedClub === CLUB.FC_AHN ? 'secondary' : 'ghost'}
			onclick={() => onClickClub(CLUB.FC_AHN)}
		>
			{CLUB.FC_AHN}
		</Button>
		<Separator orientation="vertical" class="mx-0 sm:mx-1" />

		<Button
			class="mx-0.5 px-1  sm:mx-1 sm:px-3"
			size="sm"
			variant={selectedClub === CLUB.FC_BO ? 'secondary' : 'ghost'}
			onclick={() => onClickClub(CLUB.FC_BO)}
		>
			{CLUB.FC_BO}
		</Button>
		<Separator orientation="vertical" class="mx-0 sm:mx-1" />

		<Button
			class="mx-0.5 px-1 sm:mx-1 sm:px-3"
			size="sm"
			variant={selectedClub === CLUB.FC_KIM ? 'secondary' : 'ghost'}
			onclick={() => onClickClub(CLUB.FC_KIM)}
		>
			{CLUB.FC_KIM}
		</Button>
	</div>

	<div class="relative mx-auto mt-16 h-[60vh] max-w-6xl md:h-full">
		<!-- Field Background -->
		<img
			class="h-full w-full"
			src="https://s1.fifaaddict.com/fo4/field-tactic.png"
			alt={selectedClub}
		/>

		<!-- Players Overlay -->
		<div class="absolute inset-0 flex flex-col justify-around space-y-20 px-2 py-2">
			<!-- Top Row (3 players) -->
			<div class="flex justify-center">
				{#each formation.top as player}
					<div
						class="-my-20 flex w-1/4 scale-[0.75] items-start justify-center md:-my-16 md:scale-50"
					>
						<PlayerCard {player} playerImage={null} />
					</div>
				{/each}
			</div>

			<!-- Middle Row (3-4 players) -->
			<div class="flex justify-center">
				{#each formation.middle as player}
					<div
						class="-my-20 flex w-1/5 scale-[0.75] items-center justify-center md:-my-16 md:scale-50"
					>
						<PlayerCard {player} playerImage={null} />
					</div>
				{/each}
			</div>

			<!-- Bottom Row (3 players) -->
			<div class="flex justify-center">
				{#each formation.bottom as player}
					<div
						class="-my-20 flex w-1/4 scale-[0.75] items-end justify-center md:-my-16 md:scale-50"
					>
						<PlayerCard {player} playerImage={null} />
					</div>
				{/each}
			</div>
		</div>
	</div>
</div>
