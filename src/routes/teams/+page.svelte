<script lang="ts">
	import { goto } from '$app/navigation';
	import type { Player } from '$lib/types/Player';

	import { Separator } from '$lib/components/ui/separator/index.js';

	import { CLUB } from '@/data/players.js';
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
	const topPlayers = $derived(
		selectedPlayers.sort((a, b) => b.overallRating - a.overallRating).slice(0, 10)
	);

	// Distribute players into formation (3-4-3 or 3-3-3)
	const formation = $derived.by(() => {
		console.log('TOP PLAYERS IN FORMATION:', topPlayers);
		const count = topPlayers.length;
		if (count === 10) {
			return {
				top: topPlayers.slice(0, 3),
				middle: topPlayers.slice(3, 7),
				bottom: topPlayers.slice(7, 10)
			};
		} else if (count >= 9) {
			return {
				top: topPlayers.slice(0, 3),
				middle: topPlayers.slice(3, 6),
				bottom: topPlayers.slice(6, 9)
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
	<div class="rounded-lg border border-zinc-700 bg-zinc-900 p-4 pb-8 sm:p-6 sm:pb-6">
		<h1 class="text-3xl font-bold text-white">25/26 CPL 팀</h1>

		<div class="mt-6 flex h-5 flex-wrap items-center space-x-2 text-sm text-white">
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
			<Separator orientation="vertical" class="mx-0 sm:mx-1" />

			<Button
				class="mx-0.5 px-1 sm:mx-1 sm:px-3"
				size="sm"
				variant={selectedClub === CLUB.FC_PARK ? 'secondary' : 'ghost'}
				onclick={() => onClickClub(CLUB.FC_PARK)}
			>
				{CLUB.FC_PARK}
			</Button>
		</div>
	</div>

	<div class="relative mx-auto mt-20 h-[50vh] max-w-6xl md:h-full">
		<!-- Field Background -->
		<img
			class="h-full w-full"
			src="https://s1.fifaaddict.com/fo4/field-tactic.png"
			alt={selectedClub}
		/>

		<!-- Players Overlay -->
		<div class="absolute inset-0 flex flex-col justify-between px-2 py-2">
			<!-- Top Row (3 players) -->
			<div class="flex items-start justify-around">
				{#each formation.top as player}
					<div class="-my-20 scale-[0.75] md:-my-16 md:scale-50">
						<PlayerCard {player} playerImage={null} />
					</div>
				{/each}
			</div>

			<!-- Middle Row (3-4 players) -->
			<div class="flex items-center justify-around">
				{#each formation.middle as player}
					<div class="-my-20 scale-[0.75] md:-my-16 md:scale-50">
						<PlayerCard {player} playerImage={null} />
					</div>
				{/each}
			</div>

			<!-- Bottom Row (3 players) -->
			<div class="mb-12 flex items-end justify-around">
				{#each formation.bottom as player}
					<div class="-my-20 scale-[0.75] md:-my-16 md:scale-50">
						<PlayerCard {player} playerImage={null} />
					</div>
				{/each}
			</div>
		</div>
	</div>
</div>
