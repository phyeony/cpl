<script lang="ts">
	let { player, playerImage } = $props();
	console.log('PLAYER IN CARD:', player);
	let showPlayerImage = false;
</script>

<div class="relative w-fit">
	<!-- Card Background Image -->
	<img
		src="https://ssl.nexon.com/s2/game/fc/online/obt/externalAssets/new/card/ICONTM.png"
		alt="player-card"
		class="m-0 min-h-[200px] w-full min-w-[100px] p-0"
	/>

	<!-- Top Left: Overall Rating and Position -->
	<div class=" absolute top-7 left-5 flex flex-col items-center justify-start sm:top-18 sm:left-20">
		<h1 class="text-2xl leading-none font-bold text-zinc-900 sm:text-4xl">
			{player.overallRating}
		</h1>
		<h2 class="text-xl leading-tight font-semibold text-zinc-800 sm:text-2xl">{player.position}</h2>
	</div>

	<!-- Center: Player Photo -->
	{#if showPlayerImage}
		<div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2">
			<Avatar.Root class="h-20 w-20 lg:h-30 lg:w-30">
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
	{/if}

	<!-- Bottom Center: Player Name -->
	<div class="absolute bottom-10 left-1/2 -translate-x-1/2 sm:bottom-20">
		<h1 class="text-base font-bold whitespace-nowrap text-zinc-900">{player.name}</h1>
	</div>
</div>
