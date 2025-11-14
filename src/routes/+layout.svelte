<script lang="ts">
	export const prerender = true;
	import '../app.css';
	import favicon from '$lib/assets/favicon.svg';
	import * as NavigationMenu from '$lib/components/ui/navigation-menu';
	import logo from '$lib/assets/kakao_login_small.png';
	let { children } = $props();
	import { navigationMenuTriggerStyle } from '$lib/components/ui/navigation-menu/navigation-menu-trigger.svelte';
	import AccountIcon from '~icons/mdi-light/account';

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
	<div class="ml-1 flex w-screen justify-between p-4 pb-0 sm:p-4">
		<a href="/" class="text-2xl font-semibold text-white italic">CPL</a>
		<a href="/profile">
			<AccountIcon class="text-2xl text-white" />
		</a>
	</div>
	<NavigationMenu.Root class="mt-2 bg-transparent  text-base">
		<NavigationMenu.List class="ml-4 flex w-screen flex-wrap justify-between">
			<NavigationMenu.List class=" flex flex-wrap">
				<NavigationMenu.Item>
					<NavigationMenu.Link>
						{#snippet child()}
							<a
								href="/matches"
								class="inline-flex h-10 items-center justify-center rounded-md px-3 py-1 font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
							>
								일정
							</a>
						{/snippet}
					</NavigationMenu.Link>
				</NavigationMenu.Item>

				<NavigationMenu.Item>
					<NavigationMenu.Link>
						{#snippet child()}
							<a
								href="/table"
								class="inline-flex h-10 items-center justify-center rounded-md px-3 py-1 font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
							>
								순위
							</a>
						{/snippet}
					</NavigationMenu.Link>
				</NavigationMenu.Item>
				<NavigationMenu.Item>
					<NavigationMenu.Link>
						{#snippet child()}
							<a
								href="/players"
								class="inline-flex h-10 items-center justify-center rounded-md px-3 py-1 font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
							>
								선수
							</a>
						{/snippet}
					</NavigationMenu.Link>
				</NavigationMenu.Item>
				<NavigationMenu.Item>
					<NavigationMenu.Link>
						{#snippet child()}
							<a
								href="/teams"
								class="inline-flex h-10 items-center justify-center rounded-md px-3 py-1 font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
							>
								팀
							</a>
						{/snippet}
					</NavigationMenu.Link>
				</NavigationMenu.Item>

				<!-- 			
				<NavigationMenu.Item>
					<NavigationMenu.Link>
						{#snippet child()}
							<form method="POST" action="?/login">
								<button>
									<img
										src={logo}
										alt="Kakao login button"
										class="inline-flex items-center justify-center rounded-md px-2 py-1  font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
									/>
								</button>
							</form>

							</a> 
						{/snippet}
					</NavigationMenu.Link>
				</NavigationMenu.Item> -->
			</NavigationMenu.List>
			<!-- <NavigationMenu.Item class="mr-2">
				<NavigationMenu.Link>
					{#snippet child()}
						<form method="POST" action="?/login">
							<button>
								<img
									src={logo}
									alt="Kakao login button"
									class="inline-flex items-center justify-center rounded-md px-2 py-1  font-medium text-zinc-300 transition-colors hover:bg-zinc-800 hover:text-white focus:bg-zinc-800 focus:text-white focus:outline-none disabled:pointer-events-none disabled:opacity-50"
								/>
							</button>
						</form>

						</a> 
					{/snippet}
				</NavigationMenu.Link>
			</NavigationMenu.Item> -->
		</NavigationMenu.List>
	</NavigationMenu.Root>
	<div class="container mx-auto p-3 sm:p-5">
		{@render children?.()}
	</div>
</div>
