<script lang="ts">
	import { Button } from '$lib/components/ui/button';
	let { playerId }: { playerId: number } = $props();
</script>

<Button
	id={playerId.toString()}
	size="sm"
	href={`/players/${playerId}`}
	variant="outline"
	class="border-zinc-700 bg-zinc-900 text-white"
>
	상세보기
</Button>
