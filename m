Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028545;
	b=o98v+nBRgIJD3oPW4+umNNB4CdSOQ6Kdr4wYcemz00M/h2GGPykQWNKGffWRC5m8Ctvv
	 hD8pd4Q7X/kFEaob8QM/mwYXZln0XB6o8TBDA57W1hvkSoSrUng6BNgoWjfxH2FhrY8S9
	 TiOl+oV96Ny8izLZR70P0s/cJc6CJVPFk6Vd1EQEVDY8fEi1XiPNabsBZ12r6mofX1YZF
	 KAmrmGzkMg8sbzG5c/3el+4sIWeJwIqMCxHgRbhuKHjozGQuGFvwY2RF+dKJnM/RUcNxU
	 6LyArxTF/g6A2Ty1F5rx1OkthvmOKqJaiiINXEnaXwxKCUNKfeK0MQ8OAbZqmg4hJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yW13ti7hm8U9gqV69SunulMLq9el7WCSp0S6iDd83+A=;
	b=kP0jycedeed366Qs7FvudyU+ysYrwKGkZoOGEF2SXyXqg598Fas6WSiD472eyO+Y7tP2
	 qmsS8EZ1QEtoge/RwacKiLQdi604L/Ygelz32Nq5jwDLZHr3FY+XcUF/XBh3Km8cs+g/w
	 2rwrLM5X9RvRIxaqKaNJcFbxucK6jSovc/wZ89c6rune5V8nkSfyhsiaBP7xgxPG8bVt2
	 RHxVlcuVRrwBd98CLDnHXdhIM/fqtWXJunTGsWTebe8S1rS1nhuA/gdwM6L1EVsWj4lfx
	 9w4Wss6iMz6u9ZF4k5Arx0aoRhmYrhM56PC7A7izSQ3YkLtxl0XKx+d0na2I7DfEm8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojnbnIJ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CC2606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojnbnIJ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F58B1F01562;
	Fri, 11 Dec 2026 22:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028544;
	bh=yW13ti7hm8U9gqV69SunulMLq9el7WCSp0S6iDd83+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ojnbnIJ1wlBCQ03olc7VAcGTGg50z+ep9soYe7wa0S667TfoqklBCk1qIpBI3ojpb
	 J2npiFQ4UvSOopNtDW8KtrJGruXpljntPPpJVtGWrJTNvSP7wd9rxPb1/akuXrRjbW
	 RCC1IPfv96yHzEkdu4sAbZye9FVQASIlvjnzzwW1xjKfisVvLqzcD5TR3hHUsBjjtF
	 koB0jDD1/OdmM/wJjq5RvHL/3s+R9bq5t5Xe5XiDiHEqJrgzINmsG0k4irBSdDdn97
	 0ximryNF/n/BYXQhBkZZcYWEpAzh2kVeCAKBKY3FWw9xFdNQxfMc//6ViNmiEekdd2
	 3M7EJw7cn0Tgg==
Message-ID: <sashiko-outbox-264684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 17/18] ntfs: zero a partly initialized cluster before
 raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-17-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-17-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:35:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: sub-cluster O_DIRECT appends flush zeroed pagecache
  before DIO
- [Medium] ntfs: sub-cluster appends double-zero under invalidate_lock
  and runlist.lock
--

commit 40626999e6903aa1e2e1c5e61a0817a531e1971f
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit changes __ntfs_extend_initialized_size() to zero from the old
initialized size to the end of its containing cluster, capped at new_size,
rather than stopping at the write offset.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9d44817ec0a24..ecda69bdff3c7 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2650,9 +2650,19 @@ int __ntfs_extend_initialized_size(struct inode *v=
i, const loff_t offset,
>  		clear_size =3D max_t(loff_t, i_size_read(vi), new_size);
>  		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
> =20
> -		if (old_init_size < offset) {
> +		/*
> +		 * Zero up to the write, and the rest of the cluster that holds
> +		 * the old initialized size even where the write will copy
> +		 * into it: the new size is set before the copy, and writeback
> +		 * that allocates the cluster meanwhile writes only its dirty
> +		 * blocks, so its other blocks below the new size would read
> +		 * what the disk held there before.
> +		 */
> +		zero_end =3D round_up(old_init_size, ni->vol->cluster_size);
> +		zero_end =3D max(offset, min(new_size, zero_end));
> +		if (old_init_size < zero_end) {
>  			err =3D iomap_zero_range(vi, old_init_size,
> -					       offset - old_init_size,
> +					       zero_end - old_init_size,
>  					       NULL, ntfs_seek_iomap_next,
>  					       &ntfs_iomap_folio_ops, NULL);
>  			if (err)

[Severity: High]
Does this regress sub-cluster O_DIRECT appends by forcing a synchronous
page-cache flush before every direct write?

ntfs_file_write_iter() calls __ntfs_extend_initialized_size() for both
buffered and IOCB_DIRECT writes before calling ntfs_dio_write_iter().  When
old_init_size is mid-cluster in an already-allocated cluster,
iomap_zero_range() now zeroes and dirties page-cache folios for the write.

ntfs_dio_write_iter() -> __iomap_dio_rw() -> kiocb_invalidate_pages() then
calls filemap_write_and_wait_range() and invalidate_inode_pages2_range(),
flushing those zeroed folios to disk and evicting them before the direct
I/O bio overwrites the same blocks.

This doubles write amplification and synchronous disk I/O round-trips on
sub-cluster O_DIRECT appends, and can fall back to buffered I/O if
invalidation returns -EBUSY.  Should this extra cluster zeroing be skipped
for IOCB_DIRECT writes?

[Severity: Medium]
On buffered writes, does this double-zero sequential sub-cluster appends
while holding vi->i_mapping->invalidate_lock exclusively?

For every append inside a partly initialized cluster, iomap_zero_range()
zeroes and dirties the folios that ntfs_file_buffered_write() immediately
overwrites.  Each write also takes an extra down_write(&ni->runlist.lock)
and can sleep in balance_dirty_pages_ratelimited(), stalling page faults.

This also runs when ni->vol->cluster_size =3D=3D i_blocksize(vi), where
single-block clusters cannot have clean sibling blocks (unlike
ntfs_uncopied_limit(), which checks cs > i_blocksize(VFS_I(ni))).

In addition, on a full-folio extending overwrite of an evicted IOMAP_MAPPED
folio with an unaligned old_init_size, starting iomap_zero_range()
mid-block bypasses __iomap_write_begin()'s full-folio fast path and triggers
a synchronous disk read via iomap_bio_read_folio_range_sync().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D17
