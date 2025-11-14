<script lang="ts">
	import Button from '@lib/components/ui/button/button.svelte';

	import { page } from '$app/state';

	// page.url.searchParams.get('code');
</script>

<form method="POST" action={`?/login&code=${page.url.searchParams.get('code')}`}>
	<div class="flex flex-col items-center p-2">
		<Button variant="noHover" class="mt-2 w-full bg-yellow-300 text-zinc-800" type="submit">
			<svg xmlns="http://www.w3.org/2000/svg" width="15" height="13" fill="none" viewBox="0 0 15 13"
				><path
					fill="#181602"
					d="M7.49.367C3.63.367.5 2.707.5 5.599c0 1.787 1.204 3.364 3.04 4.306l-.733 2.617s-.12.258.07.373a.3.3 0 0 0 .388 0l3.36-2.141c.29.026.582.045.885.045 3.86 0 6.99-2.337 6.99-5.233 0-2.897-3.15-5.2-7.01-5.2"
				></path></svg
			>
			카카오로 계속하기
		</Button>
	</div>
</form>
