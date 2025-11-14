import type { ColumnDef } from '@tanstack/table-core';
import type { PlayerWithClub } from '@lib/types/queries';
import { displayBestFoot, returnUnknownIfZero } from '@lib/player-utils';
import { Checkbox } from '$lib/components/ui/checkbox/index.js';
import { renderComponent } from '$lib/components/ui/data-table/index.js';
import DetailsButton from './details-button.svelte';

export const columns: ColumnDef<PlayerWithClub>[] = [
	{
		id: 'select',
		header: ({ table }) =>
			renderComponent(Checkbox, {
				checked: table.getIsAllPageRowsSelected(),
				indeterminate: table.getIsSomePageRowsSelected() && !table.getIsAllPageRowsSelected(),
				onCheckedChange: (value) => table.toggleAllPageRowsSelected(!!value),
				'aria-label': 'Select all',
				class:
					'data-[state=checked]:bg-zinc-300 data-[state=checked]:border-zinc-300 data-[state=checked]:text-zinc-900'
			}),
		cell: ({ row }) =>
			renderComponent(Checkbox, {
				checked: row.getIsSelected(),
				onCheckedChange: (value) => row.toggleSelected(!!value),
				'aria-label': 'Select row',
				class:
					'data-[state=checked]:bg-zinc-300 data-[state=checked]:border-zinc-300 data-[state=checked]:text-zinc-900'
			}),
		enableSorting: false,
		enableHiding: false
	},
	{
		id: 'rank',
		accessorKey: 'rank',
		header: '순위'
	},
	{
		id: 'name',
		accessorKey: 'name',
		header: '이름'
	},
	{
		id: 'overallRating',
		accessorKey: 'overallRating',
		header: '총점',
		cell: ({ row }) => {
			return returnUnknownIfZero(row.original.overallRating);
		}
	},
	// {
	// 	accessorKey: 'attributes.pace',
	// 	header: '스피드',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.pace);
	// 	}
	// },
	// {
	// 	accessorKey: 'attributes.shooting',
	// 	header: '슛',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.shooting);
	// 	}
	// },
	// {
	// 	accessorKey: 'attributes.passing',
	// 	header: '패스',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.passing);
	// 	}
	// },
	// {
	// 	accessorKey: 'attributes.dribbling',
	// 	header: '드리블',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.dribbling);
	// 	}
	// },
	// {
	// 	accessorKey: 'attributes.defending',
	// 	header: '수비',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.defending);
	// 	}
	// },
	// {
	// 	accessorKey: 'attributes.physical',
	// 	header: '피지컬',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.physical);
	// 	}
	// },
	// {
	// 	accessorKey: 'attributes.stamina',
	// 	header: '체력',
	// 	cell: ({ row }) => {
	// 		return returnUnknownIfZero(row.original.attributes?.stamina);
	// 	}
	// },

	{ accessorKey: 'position', header: '포지션' },
	{
		accessorKey: 'club',
		header: '소속팀',
		cell: ({ row }) => {
			return row?.original.club?.name ?? '무소속';
		}
	},
	{
		id: 'details',
		accessorKey: 'details',
		header: '상세정보',
		cell: ({ row }) => {
			return renderComponent(DetailsButton, {
				playerId: row.original.id
			});
		}
	}

	// {
	// 	accessorKey: 'bestFoot',
	// 	header: '주발',
	// 	cell: ({ row }) => {
	// 		return displayBestFoot(row.original.bestFoot);
	// 	}
	// }
];

const generateColumns = (
	filterPredicate: (
		value: ColumnDef<PlayerWithClub>,
		index: number,
		array: ColumnDef<PlayerWithClub>[]
	) => unknown
): ColumnDef<PlayerWithClub>[] => columns.filter(filterPredicate);

export const columnsWithoutSelect = generateColumns((column) => column.id !== 'select');
export const columnsWithoutDetails = generateColumns((column) => column.id !== 'details');
export const columnsWithoutRankAndDetails = generateColumns(
	(column) => column.id !== 'rank' && column.id !== 'details'
);
