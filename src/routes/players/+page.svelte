<script lang="ts">
	import DataTable from '$lib/components/ui/data-table/players/table.svelte';
	import { columnsWithoutSelect } from '$lib/components/ui/data-table/players/column.js';

	let { data } = $props();
</script>

<div class="space-y-6">
	<DataTable data={data.players} columns={columnsWithoutSelect} />
</div>
