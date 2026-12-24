Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108274;
	b=N3HiE24w6aRU7GfMh0xoNckkKemx0aOtyvVEoMqsPIEVZedCahT1AGi4QY0dGupBRmHz
	 d6GykhHNc/2/xnXDushmdRvHGhCrb5h7t+XahIbJ4vbxtC1JM4StiyaYII20v7gtBsYAl
	 4IkbGpkpMv/lMB/FxvZSZ6iCIX7dizjoyAHWXcErBOSkuJEnhXiT+RFYXBXwEi7ZobTdd
	 anPJSYQJmaErhMTPD2lzZaS0nYOeW0FBoN2zT4N3q054Kv63odcN0l+FavWND/QEFQSP/
	 DYYvidxz5sMfzJIg3hm65f8TISBeiwQ56Vyr5OZVkReaVWjDGj0lOIyfeuFCtgHbDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dZpjUc2tAGkel702rB6g50vYR6h8Y6r2DrLPWVuaaf0=;
	b=pI9d6Ff4iWf3eaELsY5l6ZQe9sFRiaJ0qwerCMXYuTGeo8B7dBX2ThIkSvQCHrZNs4h0
	 hKtigDK6QTCLnH1Sm2Zpo7oRxo2XYnnVAR9P4OSqE9vBj2TWWjIDj26cmUZecf3kaPIve
	 9YXrKXjJuMVFO2gOe7PiPGgLHM4SA6QFULomhCvE+MlcMlyHzFuD8kdMfTu4L107OczTI
	 9R1rho5kOHmkkOZVTgKcZ7XZoc/ZVysvZVjRQ5B2UsUHBJoudJ/bTSjMf3LLKN1Du2oET
	 ThbhvcpPZ9cdB6Ws3BlLsCGiCYdoi/c4879AGFGlNNSEC6BYBeFRJ9AUv2kmcrVGIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0xUAief;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85669606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 10:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0xUAief
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A74C1F000D9;
	Thu, 24 Dec 2026 10:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108274;
	bh=dZpjUc2tAGkel702rB6g50vYR6h8Y6r2DrLPWVuaaf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l0xUAieftfsMC1kTWzpV21Af/Xv9RZqi33vTexYInHLrByCG3N8Ye0Heq13vAVJuD
	 NhPDXzSjLh+OLMxMc1pRYKypdEBD+6gMCuRFftYJukG/k6AVRmrILTgF8dQ8GyHR/C
	 +3PYbGd63yNDzdbB1R2vIh8pbuQyBslhvW4j2jk7jFmmC48rJYqEZ5swgJ+SPVyeeP
	 Oh0p4W9lO7XVhkcgpm4JQTcnY0VxgCQYG401iV0MFoBn3wJdOXTvq636jAI5i1i+sh
	 W/+3quamlqcvuX5AUOi/K4xwr7ey9LR2NnJOgxAdFeRMKmZc9r7oxAnjpZ2nFiY/1E
	 mmEtuEVUKotcg==
Message-ID: <sashiko-outbox-287194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: fix mft_zone_multiplier being rejected on first
 mount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luciano Nery" <luciano@lucianonery.dev>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224102628.1988111-1-luciano@lucianonery.dev>
References: <20261224102628.1988111-1-luciano@lucianonery.dev>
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
Date: Thu, 24 Dec 2026 10:31:13 +0000

> Mounting with mft_zone_multiplier set to 2, 3 or 4 always fails:
>=20
>   # mount -t ntfs -o mft_zone_multiplier=3D2 /dev/loop0 /mnt
>   ntfs: ntfs_parse_param(): Cannot change mft_zone_multiplier on remount.
>=20
> ntfs_init_fs_context() sets the multiplier to its default of 1 before
> the options are parsed, so the check that is meant to refuse a change on
> remount sees a nonzero value on the first mount too, and only accepts 1.
>=20
> Do the check only when reconfiguring, and compare with the value the
> mounted volume uses.
>=20
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Opus 5.6 subagents.
>=20
> Tested in QEMU on an image made with mkntfs. With this change the values
> 1 to 4 can be mounted and show up in /proc/mounts, changing the value on
> remount is still refused, and remounting with the same value or without
> the option works.
>=20
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224102628.1988=
111-1-luciano@lucianonery.dev?part=3D1
