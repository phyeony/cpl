<script lang="ts">
	import * as Avatar from '$lib/components/ui/avatar/index.js';
	let { player, playerImage } = $props();
	console.log('PLAYER IN CARD:', player);
	let showPlayerImage = false;
</script>

<div class="relative w-fit">
	<!-- Card Background Image -->
	<img
		src="https://ssl.nexon.com/s2/game/fc/online/obt/externalAssets/new/card/ICONTM.png"
		alt="player-card"
		class="min-h-[200px] w-full min-w-[100px]"
	/>

	<!-- Top Left: Overall Rating and Position -->
	<div
		class=" absolute top-17 left-18 flex flex-col items-center justify-start sm:top-18 sm:left-20"
	>
		<h1 class="text-3xl leading-none font-bold text-zinc-600 sm:text-4xl">
			{player.overallRating}
		</h1>
		<h2 class="text-xl leading-tight font-semibold text-zinc-500 sm:text-2xl">{player.position}</h2>
	</div>

	<!-- Center: Player Photo -->
	<!-- {#if showPlayerImage} -->
	<div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2">
		<Avatar.Root class="h-40 w-40">
			{#if playerImage}
				<enhanced:img
					src={playerImage}
					alt={player.name}
					class="h-40 w-40 rounded-full object-cover"
				/>
			{:else}
				<Avatar.Fallback class="bg-zinc-800 text-5xl text-white"
					>{player.name.charAt(0)}</Avatar.Fallback
				>
			{/if}
		</Avatar.Root>
	</div>
	<!-- {/if} -->

	<!-- Bottom Center: Player Name -->
	<div class="absolute bottom-15 left-1/2 -translate-x-1/2 sm:bottom-20">
		<h1 class="text-2xl font-bold whitespace-nowrap text-zinc-600">{player.name}</h1>
	</div>
</div>
