<script lang="ts">
	import DataTable from '$lib/components/ui/data-table/players/table.svelte';
	import { columnsWithoutRankAndDetails } from '$lib/components/ui/data-table/players/column.js';
	import Button from '@lib/components/ui/button/button.svelte';
	import type { PlayerWithClub } from '$lib/types/queries.ts';
	import { redirect } from '@sveltejs/kit';

	// This route is not used anymore
	redirect(303, '/signup');
	let { data } = $props();

	let selectedPlayers: PlayerWithClub[] = $state([]);
	// TODO better typing
	function handleSelect(selectedRows: PlayerWithClub[]) {
		console.log('Selected Rows:', selectedRows);
		selectedPlayers = selectedRows;
	}

	function handleRegister() {
		console.log('Register clicked');
		if (selectedPlayers.length === 0) {
			alert('선수를 선택해주세요.');
			return;
		} else if (selectedPlayers.length > 1) {
			alert('한 명의 선수만 선택할 수 있습니다.');
			return;
		}

		// Action and update player table with kakaoid
		// Or Remote Functions

		// Redirect to account page
	}
</script>

<div class="space-y-4">
	<div class="rounded-lg border border-zinc-700 bg-zinc-900 p-6">
		<h1 class="text-3xl font-bold text-white">25/26 CPL 선수</h1>
		<p class="mt-2 text-zinc-400">본인을 선수 목록에서 찾아 등록하세요.</p>
	</div>
	<DataTable data={data.players} columns={columnsWithoutRankAndDetails} onSelect={handleSelect} />

	<div class="flex justify-end">
		<Button variant="custom" onclick={handleRegister} disabled={selectedPlayers.length === 0}
			>완료</Button
		>
	</div>
</div>
