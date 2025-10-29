import type { ColumnDef } from '@tanstack/table-core';
import type { Player } from '@/types/Player';
import { displayBestFoot, returnUnknownIfZero } from '@/player-utils';

export const columns: ColumnDef<Player>[] = [
	{
		accessorKey: 'ranks',
		header: '순위'
	},
	{
		accessorKey: 'name',
		header: '이름'
	},
	{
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
	{ accessorKey: 'club', header: '소속팀' }

	// {
	// 	accessorKey: 'bestFoot',
	// 	header: '주발',
	// 	cell: ({ row }) => {
	// 		return displayBestFoot(row.original.bestFoot);
	// 	}
	// }
];
