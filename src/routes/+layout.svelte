<script lang="ts">
	export const prerender = true;
	import '../app.css';
	import favicon from '$lib/assets/favicon.svg';
	import * as NavigationMenu from '$lib/components/ui/navigation-menu';

	let { children } = $props();
	import { navigationMenuTriggerStyle } from '$lib/components/ui/navigation-menu/navigation-menu-trigger.svelte';

	const components: { title: string; href: string; description: string }[] = [
		{
			title: 'Alert Dialog',
			href: '/docs/components/alert-dialog',
			description:
				'A modal dialog that interrupts the user with important content and expects a response.'
		},
		{
			title: 'Hover Card',
			href: '/docs/components/hover-card',
			description: 'For sighted users to preview content available behind a link.'
		}
	];
</script>

<svelte:head>
	<link rel="icon" href={favicon} />
	<title>CPL</title>
</svelte:head>

<div class="min-h-screen bg-zinc-950">
	<NavigationMenu.Root class="bg-transparent p-2 sm:p-4">
		<NavigationMenu.List>
			<NavigationMenu.Item>
				<NavigationMenu.Link>
					{#snippet child()}
						<a
							href="/"
							class="inline-flex h-10 items-center justify-center rounded-md px-4 py-2 text-sm font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
						>
							Home
						</a>
					{/snippet}
				</NavigationMenu.Link>
			</NavigationMenu.Item>
			<NavigationMenu.Item>
				<NavigationMenu.Link>
					{#snippet child()}
						<a
							href="/stats"
							class="inline-flex h-10 items-center justify-center rounded-md px-4 py-2 text-sm font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
						>
							Stats
						</a>
					{/snippet}
				</NavigationMenu.Link>
			</NavigationMenu.Item>
			<NavigationMenu.Item>
				<NavigationMenu.Link>
					{#snippet child()}
						<a
							href="/teams"
							class="inline-flex h-10 items-center justify-center rounded-md px-4 py-2 text-sm font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
						>
							Teams
						</a>
					{/snippet}
				</NavigationMenu.Link>
			</NavigationMenu.Item>
		</NavigationMenu.List>
	</NavigationMenu.Root>
	<div class="container mx-auto p-3 pt-0 sm:p-5">
		{@render children?.()}
	</div>
</div>
