<script lang="ts">
	import { page } from '$app/state';

	if (page.url.hash.includes('iss=http')) {
		window.location.href = '/';
	}

	import { Button, Card } from 'm3-svelte';
	import HandleEntry from '#lib/HandleEntry.svelte';
	import { goto } from '$app/navigation';
	import { login, session } from '#lib/auth.ts';

	let handle_entry: HandleEntry | undefined;
	let handle = $derived(handle_entry?.getHandle());

	console.log(session);
	if (session !== undefined) {
		goto(`/profile/${session.sub}`);
	}
</script>

<svelte:head>
	<title>Rulolo Login</title>
</svelte:head>

<div style="align-self: center;">
	<Card variant="filled">
		<div style="display: flex; gap: 12px; flex-direction: column; max-width: 80ch;">
			<h1>Welcome to Rulolo!</h1>
			<span>
				Rolulo is an AT Protocol application for managing characters and eventually entire worlds.
				(inspired by Toyhouse)
			</span>
			<HandleEntry
				bind:this={handle_entry}
				onSubmit={async () => {
					await login(handle!);
				}}
			/>
			<div style="display: flex; justify-content: end;">
				<Button variant="filled" onclick={async () => await login(handle!)} style="height: 40px;"
					>Log in with AT Protocol (Bluesky)</Button
				>
			</div>
		</div>
	</Card>
</div>

<style>
	:global(.main-split) {
		justify-content: center;
	}
</style>
