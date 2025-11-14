<script lang="ts">
	import DataTable from '$lib/components/ui/data-table/players/table.svelte';
	import { columnsWithoutRankAndDetails } from '$lib/components/ui/data-table/players/column.js';
	import Button from '@lib/components/ui/button/button.svelte';

	let { data } = $props();
</script>

<div class="space-y-6">
	<div class="rounded-lg border border-zinc-700 bg-zinc-900 p-6">
		<h1 class="text-3xl font-bold text-white">25/26 CPL 선수</h1>
		<p class="mt-2 text-zinc-400">본인을 선수 목록에서 찾아 등록하세요.</p>
	</div>
	<DataTable data={data.players} columns={columnsWithoutRankAndDetails} />

	<Button class="mt-4">다음</Button>
</div>
