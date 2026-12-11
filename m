Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950397;
	b=V56KULOF/uUHutRWAvS0Xl8pgM4P0CzSA1si8UwWUAhbOz/06Z15LR1ek9GvosrbbjUF
	 6k+Nah4fbiWN6SIaMymbdHkA+XhU0T6ebuFVhoqAlhJKb8DAoFKV6SACG4eqKwBCHYQw2
	 7ENNObziCuOmsTfkRGnWcoENEujb+RQcj/IdsjnBYV0cvad5fH5Um3cEcom5t23bhJIff
	 jyvo8IuR8pAhwIqY0IuA4BKrR+q2gP0K68VARbr/p8m/s2qQuH4eQFKAXZkFxiPoPjacK
	 2WbRgtYmYsf7vJb+kGQwCbTGorJMqgPUlzjxA8EUrEOsR25RYY1YKmJmUe2RBVJfNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ocfhD7m5byLOZR45moT7EGE+rIwtQq9U35JruUPrbXc=;
	b=hJw2mqlJyFVjLVzqJQ7vDfCJzOESlqNqihIHoeLnCxb7x2u79CSGRdRpIFjBkC+YgmNv
	 tvt84XFrHiJ2gKk6ja+Mxk5zoofWWm8yMaxt+6VHhl1zIxzUMkjUeXret3S2NjuYVnE7f
	 FUMxGtlN9XjqHbesEhltdwwd5VAmdm8MlFN+7ZiEXEoZROoUoTMn5LqG9tUbGJDlA/4D8
	 2H3KaoUfmyj2Bz83ItF52S5EprreZtOD7iGyk1k480ZOqmCK7hrlw66OsMqVV3xCf78Rt
	 vE1XRsa5LvxDpR3VLXydQ7T6hcIl4AFglbk8VsTsLFugmL6KZf6rPwg1uo2+CLAuObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il5U6w3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA87E606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 00:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il5U6w3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7C91F0092B;
	Fri, 11 Dec 2026 00:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950397;
	bh=ocfhD7m5byLOZR45moT7EGE+rIwtQq9U35JruUPrbXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=il5U6w3gm73UQDiHUjaY+gxnxTcp1BkMHDhGvAjGIHFcdpp37W+4MAz3UCcbdnQjN
	 8WU0fiPvjKthYkKorQmj/448BDUaRbSxvHmeLv6Lmk0KqKCNetyBl/QG4m8RrOftTp
	 qBj1ZQyO+HWItywPQvKcGfQn8ubpBuzkQn52dsyCfECYlPScEazXg83Ix3t3P1fj7S
	 KwqdiuNJbZa5yO6wAoF8uAY0dDuc1POhSmBdFBdEg8CwzLkINsb7xtwlSu8cqpPF3o
	 kUTKFP6kt5Rkco37l5/is6SK6LPCGF9GLyCOt2C/Nb21YO3v0H4q5CJWek45D9Nhs6
	 +Eg3keR4onsOg==
Message-ID: <sashiko-outbox-262273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: rename the extent inode slab cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
References: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:53:17 +0000

> From: Ernest Borowski <ernest.borowski.git@proton.me>
>=20
> ntfs3 has created a slab cache named "ntfs_inode_cache" since
> it was merged in v5.15. This driver creates a cache with the same name
> for its extent inodes. Kconfig allows both drivers at the same time
> (ntfs built in or as a module, ntfs3 as a module). When both are loaded
> on a kernel with CONFIG_DEBUG_VM, the one that creates its cache second
> triggers this warning, added by commit 4c39529663b9 ("slab: Warn
> on duplicate cache names when DEBUG_VM=3Dy"):
>=20
>   kmem_cache of name 'ntfs_inode_cache' already exists
>   WARNING: mm/slab_common.c:111 at __kmem_cache_create_args+0xb0/0x410
>=20
> The cache is still created, but /proc/slabinfo and slabtop then show two
> caches with the same name, even without CONFIG_DEBUG_VM. The classic
> driver used this name too, but the warning came in v6.12, after
> the driver was removed in v6.9, so it only appears now that the driver
> is back.
>=20
> Rename the cache to "ntfs_extent_inode_cache", after what it holds. Only
> ntfs_alloc_extent_inode() allocates from it, and inodes for the VFS come
> from ntfs_big_inode_cache. ntfs3's name is left alone because it has
> been visible to users for years.
>=20
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-sl=
ab-name-v1-1-046cfbb13253@proton.me?part=3D1
