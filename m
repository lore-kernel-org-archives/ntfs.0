Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704099;
	b=yZT7zcxcdFUMOoRPHabx2+4k7bVPcSi4AeNF8qvLJ8AEhbBt/mlGO/QA8j9jGtMr2kS4
	 VjyDlPo+p44/v778UUgWXqJ9Et4oucYMMkD0+mbHou6EOKejiwJk7VOObtiMH79i1yvQp
	 lyrH0PYcvLpOlhiXzzYofUdXVFipkiALbt+vWe95U9CGB4Un6eoYqpjHyC90H5+jnwvPQ
	 ap1DlJ0oQW1nQgK6yKPHm7fYy8Vy1p41aLGtx8RYP3HwxEg/K1ldvNWY26gKlRpxVJc6W
	 fTT8gkq6L7DKG9p6Be5OJlek1coCYDghkSZkbW7D+J/xZh1JgK7kEwCcFE7PFIsfEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sL8+xO3+jsdbUs6yxn7PQHcc23k+c9978zML7+QsBjs=;
	b=oS/udCfbsNIzme/dk/mCaduhhwcH+Px2C8KpwM9Q0pohyC83YmrGjeEyRddv90kMI9Zc
	 xv7mMVta1zYWsoWSmpixeQkX3KQpJGDztkMRoUXA22NIzFUdozsL9al8UosjefNHnEmOJ
	 t6/f+ctFZigot0giAgIvPnDLgQm0wLXefXbKH9vt5XIaBfUnpEH6KCd9n/S9258oNerhk
	 6sHYmobx423oGCzn0EHRyn8itSqgdKgBNGqiGmi48FI7aXRw5Mv7xMQk6k7riXe9QuesT
	 b6Dty12rVxXw1G3LOxLEgOF9LICSJ4FzlWs5ZWEz+uX5OmocGPase1WZ21Ne9h5mTvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIjFi1E7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD3E606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIjFi1E7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30061F0092B;
	Tue,  8 Dec 2026 04:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704099;
	bh=sL8+xO3+jsdbUs6yxn7PQHcc23k+c9978zML7+QsBjs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kIjFi1E72m6xQGE78k8y8AowgvAdh/UFdiSzCNwNLgx9bLUF+bmHOHpLMssmUPZUD
	 PVL9JrbW7kzWSmeT9ReXlsg/f9Eo9V4MxeVivDCBDN3rBA46yLSzQIZIdaO7GOhbhP
	 XwThZAwBLYpao/WucKI7rBmxsq7Ib7uPOjtyPOGzAAJLK2J+gDjQe7aaFhDoRleut8
	 Xz4iBHEnUDh1rvIuKuego+YuOjBuCjG+Uc90eFk3LQnRInlr4lZTgK1g398yyba0K0
	 a4D/QzlFsPI+GgQuimM82l3Y8rO9gA4lf7AX45BumEj3IPl5PG1V0b9bv9A2Kg6l/w
	 KdhkpU7mcnrJw==
Message-ID: <sashiko-outbox-255740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/16] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-9-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-9-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 04:28:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional exclusive invalidate_lock on buffered
  write iomap_begin
--

commit d02e2a8015009ddcff6ed7efc84e40f52db7eed3
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit drops the ntfs_iomap_valid() check so writeback allocating a
delalloc run no longer aborts partial-cluster zeroing.  It instead holds
mapping->invalidate_lock across non-resident buffered write iomap_begin to
keep page faults out while new delalloc clusters are zeroed.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index dbf1ee9e4a9dd..112319e19e195 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -726,16 +689,27 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		int err;
> =20
> -	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN)
> -		return  ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> -								   length, iomap);
> -	else
> -		return ntfs_write_da_iomap_begin_non_resident(inode,
> -							      offset, length,
> -							      flags, iomap,
> -							      ntfs_iomap_flags);
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does taking filemap_invalidate_lock() unconditionally here cause avoidable
contention on buffered writes?

Partial-cluster zeroing in ntfs_write_simple_iomap_begin_non_resident() only
runs for holes that need unaligned or sub-cluster zeroing below
ni->initialized_size.  Yet every buffered write, including overwrites of
already-mapped extents, now takes invalidate_lock exclusively.

Concurrent filemap_fault() and ntfs_file_splice_read() callers hold
invalidate_lock shared across disk I/O without inode_lock, stalling buffered
writes behind them.  Conversely, sleeping in ntfs_map_runlist() or
ntfs_zero_range() -> balance_dirty_pages_ratelimited() stalls readers.

Could this check the runlist under mrec_lock and runlist.lock first, and
only drop those locks to retry under filemap_invalidate_lock() when a hole
actually needs partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D9
