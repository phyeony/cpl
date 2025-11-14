<script lang="ts">
	import { page } from '$app/state';
	console.error(page.status);
</script>

<div class="flex flex-col items-center justify-center py-14">
	<h1 class="flex text-center text-zinc-100">{page?.error?.message}</h1>
</div>
