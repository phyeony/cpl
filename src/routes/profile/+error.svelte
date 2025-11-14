<script lang="ts">
	import { page } from '$app/state';
	console.error(page.status);
</script>

<div class="flex flex-col items-center justify-center space-y-4 py-20">
	<h1 class="flex items-center text-white">{page?.error?.message}</h1>
</div>
