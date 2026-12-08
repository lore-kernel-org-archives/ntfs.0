Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701014;
	b=LEZ0TKvw+zE+5xij4LT343fUtIhJGgHOo7N+YLjbjxVd8lju0KFkbh3OHLVDnumKELvk
	 SMFwFltAWP/7VbJoSJByrX0ADegZYBpyXOLZMfNT+WywD5H7rDRKOl3zBsN6uHhyMOS6K
	 lPi/qHeOcuJgJabSaJnVEGlAZf8O2BWJXyxwa7NIVqVs8lqoaor9Cq7wkd9sPoOKpB9Ef
	 vv4z10Z/FZoHPFwzrRkqakSL2dJDCkn8c+OxVnJthY5yZYltWP7fokrSvsqvDjwFijbYn
	 LgRE7Alqa1Mwp10MF3zu5OdUWHzPBNvp9tgCE//7EdKjDQgsPmYDHjYHzk7nsnhpaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=algDwKIsf7f30r1KxWtL7t5Aac8fjL2yrQAn37bVQYo=;
	b=CKhNu9t/HLZ5VutdQGjZWW9fpRCyOoYYw6nzbWsF+gA+X/AGlSEc0NVXnVKYCpb2rPpC
	 qFaP3dHCpPp88nmNYeyHGxg0CYcwkXJ2egS+xFvmtYmGR1gIIMfE+XQpT9ChcljNUXgiM
	 uHFn13aeLfMrKApHgOzziZZl2iQdjDimLYt55lGIX1xoQI9Ml/4YzCF00I8nNejrJxRvQ
	 wGhMnhgach/me/J0suvM8dW2rNQxqEj0bAEw5pxPaBu0EhE6nPCEnxoZwxF1lcA6BUwyX
	 D5KCmDYCDfN8DXQczTiUC8gd7eNmkkvNMdcHTy/klRmYwN9R/HIUvQqxLy6CJE2L/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WscHlyDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3F4606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 03:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WscHlyDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0721F00936;
	Tue,  8 Dec 2026 03:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701014;
	bh=algDwKIsf7f30r1KxWtL7t5Aac8fjL2yrQAn37bVQYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WscHlyDg2QrKoubVYxlEYf5xN43GJoS873667RVGPmhfz9LpWzrjZxfdU0RTR+jAN
	 v6fdrJ4VFgiM1xM/my638n7sCT3n+A//ruXPNODDf8usUk2N6tbPW+B/D3a9RFpL64
	 b5rZMEXR6kH8q22AHnwwujOor4Gdl2EHAUklysieACjrvjJqw2iQf+P2r0wkouuR9c
	 qY0KFtfL8E5EVb00nzD9JGE6lN3Nht2Gro8heXMyK9tFAeJAWEQEqAKQqZPkumA98m
	 4Nbvp/52dpuBYn501uOY+nh5ntyoHBkyloVKUm0IFpueDbyK2I02TNLE3k0/YCskkG
	 QN1P2Lg7ftaUA==
Message-ID: <sashiko-outbox-255697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/16] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-6-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-6-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 03:36:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional linear runlist scan on every eviction in
  ntfs_evict_big_inode()
--

commit 80ba5568de4e8304a571819c6826fd957df5a985
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations from the
runlist when any ntfs inode is evicted, replacing the counter-based
release that previously ran only on base inode deletion.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 3aac1d7d310f8..6da51d5e69a57 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2470,6 +2469,14 @@ void ntfs_evict_big_inode(struct inode *vi)
> =20
>  	truncate_inode_pages_final(&vi->i_data);
> =20
> +	/*
> +	 * The dirty folios dropped above never reach writeback.  Give back
> +	 * the reservations of the delalloc runs they had, for named streams
> +	 * and attribute inodes as well as for base inodes.
> +	 */
> +	if (NInoNonResident(ni) && ni->runlist.rl)
> +		ntfs_release_delalloc_evicted(ni);

[Severity: Medium]
Can ntfs_release_delalloc_evicted() avoid scanning ni->runlist.rl on
evictions that never had delayed allocation?

Previously, evicting a clean inode freed ni->runlist.rl directly in
__ntfs_clear_inode().  Now every evicted non-resident inode with a
mapped runlist linearly scans all runlist_element entries right before
freeing them, faulting cold runlist pages during icache reclaim.

Since ntfs_write_simple_iomap_begin_non_resident() is the only place
that inserts LCN_DELALLOC runs, gating this call on a per-inode flag in
ni->state would keep clean read-only files and indexed directories O(1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D6
