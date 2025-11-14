<script lang="ts">
	import { LineChart } from 'layerchart';
	import { curveLinearClosed } from 'd3-shape';
	import { scaleBand } from 'd3-scale';
	import * as Chart from '$lib/components/ui/chart/index.js';
	import * as Card from '$lib/components/ui/card/index.js';
	import type { PlayerAttributes } from '$lib/types/Player';

	type Props = {
		attributes: PlayerAttributes | null;
		description?: string;
	};

	let {
		attributes = {
			pace: 70,
			shooting: 70,
			passing: 70,
			dribbling: 70,
			defending: 70,
			physical: 70,
			stamina: 70
		}
	}: Props = $props();

	// Transform player attributes into chart data
	const chartData = $derived([
		{ attribute: 'Pace', value: attributes?.pace },
		{ attribute: 'Shooting', value: attributes?.shooting },
		{ attribute: 'Passing', value: attributes?.passing },
		{ attribute: 'Dribbling', value: attributes?.dribbling },
		{ attribute: 'Defending', value: attributes?.defending },
		{ attribute: 'Physical', value: attributes?.physical },
		{ attribute: 'Stamina', value: attributes?.stamina }
	]);

	const chartConfig = {
		value: {
			label: 'Rating',
			color: 'hsl(var(--chart-1))'
		}
	} satisfies Chart.ChartConfig;
</script>

<Card.Root class="h-full min-w-[250px] border-0 bg-zinc-900">
	<Card.Content>
		<Chart.Container
			config={chartConfig}
			class="player-radar-chart mx-auto aspect-square max-h-[350px]"
		>
			<LineChart
				data={chartData}
				series={[
					{
						key: 'value',
						label: 'Rating',
						color: chartConfig.value.color
					}
				]}
				radial
				x="attribute"
				xScale={scaleBand()}
				yDomain={[0, 99]}
				points={{ r: 6 }}
				padding={12}
				props={{
					spline: {
						curve: curveLinearClosed,
						fill: 'var(--color-secondary)',
						fillOpacity: 0.6,
						stroke: 'var(--color-primary)',
						strokeWidth: 2,
						motion: 'tween'
					},
					points: {
						fill: 'var(--color-primary)/100',
						stroke: 'white',
						strokeWidth: 2,
						r: 6
					},
					xAxis: {
						tickLength: 0,
						class: 'text-white'
					},
					yAxis: {
						format: () => '',
						class: 'text-white'
					},
					grid: {
						radialY: 'linear',
						class: 'stroke-white/20'
					},
					tooltip: {
						context: {
							mode: 'voronoi'
						}
					},
					highlight: {
						lines: false,
						points: false
					}
				}}
			>
				{#snippet tooltip()}
					<Chart.Tooltip />
				{/snippet}
			</LineChart>
		</Chart.Container>
	</Card.Content>
	<Card.Footer class="flex-col gap-4 text-center text-sm">
		<div class="grid grid-cols-4 gap-3 text-lg text-white">
			<div>
				<span class="font-semibold text-zinc-300">PAC</span>
				<span class="ml-1">{attributes?.pace}</span>
			</div>
			<div>
				<span class="font-semibold text-zinc-300">SHO</span>
				<span class="ml-1">{attributes?.shooting}</span>
			</div>
			<div>
				<span class="font-semibold text-zinc-300">PAS</span>
				<span class="ml-1">{attributes?.passing}</span>
			</div>
			<div>
				<span class="font-semibold text-zinc-300">DRI</span>
				<span class="ml-1">{attributes?.dribbling}</span>
			</div>
			<div>
				<span class="font-semibold text-zinc-300">DEF</span>
				<span class="ml-1">{attributes?.defending}</span>
			</div>
			<div>
				<span class="font-semibold text-zinc-300">PHY</span>
				<span class="ml-1">{attributes?.physical}</span>
			</div>
			<div>
				<span class="font-semibold text-zinc-300">STA</span>
				<span class="ml-1">{attributes?.stamina}</span>
			</div>
		</div>
	</Card.Footer>
</Card.Root>

<style>
	:global(.player-radar-chart text) {
		fill: white;
	}
	:global(.player-radar-chart .grid line) {
		stroke: rgba(255, 255, 255, 0.2);
	}
</style>
