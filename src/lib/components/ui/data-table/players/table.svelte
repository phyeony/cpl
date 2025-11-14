<script lang="ts" generics="TData, TValue">
	import { type ColumnDef, type RowSelectionState, getCoreRowModel } from '@tanstack/table-core';
	import { createSvelteTable, FlexRender } from '$lib/components/ui/data-table';
	import * as Table from '$lib/components/ui/table';

	type DataTableProps<TData, TValue> = {
		columns: ColumnDef<TData, TValue>[];
		data: TData[];
		onSelect?: (selectedRows: TData[]) => void;
	};

	let { data, columns, onSelect }: DataTableProps<TData, TValue> = $props();

	let rowSelection = $state<RowSelectionState>({});

	const table = createSvelteTable({
		get data() {
			return data;
		},
		columns,
		getCoreRowModel: getCoreRowModel(),
		onRowSelectionChange: (updater) => {
			if (typeof updater === 'function') {
				rowSelection = updater(rowSelection);
			} else {
				rowSelection = updater;
			}
			onSelect?.(table.getFilteredSelectedRowModel().rows.map((row) => row.original));
		},
		state: {
			get rowSelection() {
				return rowSelection;
			}
		}
	});
</script>

<div class="rounded-md border border-zinc-700 bg-zinc-900">
	<Table.Root>
		<Table.Header class="bg-zinc-800">
			{#each table.getHeaderGroups() as headerGroup (headerGroup.id)}
				<Table.Row class="border-zinc-700 hover:bg-zinc-800">
					{#each headerGroup.headers as header (header.id)}
						<Table.Head colspan={header.colSpan} class="font-semibold text-zinc-200">
							{#if !header.isPlaceholder}
								<FlexRender
									content={header.column.columnDef.header}
									context={header.getContext()}
								/>
							{/if}
						</Table.Head>
					{/each}
				</Table.Row>
			{/each}
		</Table.Header>
		<Table.Body>
			{#each table.getRowModel().rows as row (row.id)}
				<Table.Row
					data-state={row.getIsSelected() && 'selected'}
					class="cursor-pointer border-zinc-700 transition-colors hover:bg-zinc-800/50"
				>
					{#each row.getVisibleCells() as cell (cell.id)}
						<Table.Cell class="text-zinc-300">
							<FlexRender content={cell.column.columnDef.cell} context={cell.getContext()} />
						</Table.Cell>
					{/each}
				</Table.Row>
			{:else}
				<Table.Row class="border-zinc-700">
					<Table.Cell colspan={columns.length} class="h-24 text-center text-zinc-400">
						No results.
					</Table.Cell>
				</Table.Row>
			{/each}
		</Table.Body>
	</Table.Root>

	<!-- <div class="flex-1 text-sm text-muted-foreground">
		{table.getFilteredSelectedRowModel().rows.length} of{' '}
		{table.getFilteredRowModel().rows.length} row(s) selected.
	</div> -->
</div>
