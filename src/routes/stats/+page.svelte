<script lang="ts">
	import DataTable from '$lib/components/ui/data-table/players/table.svelte';
	import { columns } from '$lib/components/ui/data-table/players/column.js';
	import { goto } from '$app/navigation';
	import type { Player } from '$lib/types/Player';

	let { data } = $props();

	function handleRowClick(player: Player) {
		goto(`/stats/${player.id}`);
	}
</script>

<div class="space-y-6">
	<div class="rounded-lg border border-zinc-700 bg-zinc-900 p-6">
		<h1 class="text-3xl font-bold text-white">25/26 CPL 선수</h1>
		<p class="mt-2 text-zinc-400">선수들의 다양한 통계를 확인하세요.</p>
	</div>

	<DataTable data={data.players} {columns} onRowClick={handleRowClick} />
</div>
