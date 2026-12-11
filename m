Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997745;
	b=dcs+a+UuqV9MjhTeXY4XEdTFvEHjhTIEYp8CHfjhbpCRb5Q9g+NK4M3a5H0pEXflqpg4
	 7fGV1BFAWJaxE/hJnbUxpECbDpYJm9OXY+6KDSIebWMZqqXZv/3eSEk0ZG7fqokgRrPkA
	 1pEA4jeUByYOf6iz+74YwJ8tPYHW/1BS82PKf7COzc9es7zLaxqwtWV8qv50x20eu8LMN
	 iDPQFEAN2ne8s+Nk59ugH73YhPhveOQ27SMhlIy9lSNKQk7qOB16Nrv1of9W2sJy/Q2p9
	 ebvaRFa5hSQ9wixfkF57oTOOldY7zdLjQgfohTFIzIbq/18vmEy+lcAh3wzLq8hmagA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DMGMahMIx9kAii2vLNu4bCAthMdTRf7hUvKPWqLoMnU=;
	b=2bX4Ejkng8PT1OnuasJDFBeLcOA4oOrtzQVOaMCrOF0hO5wndMxWRTxJJXG7l+lu6xjg
	 gCZwUz2FF3oarOdwESF27Vp2o04n09LegiuNjUd5XlINRB/N05eseBFjtkDcn9+sF+zba
	 CcSuYIybL8Ss3tl8xSHXVaAWJLVRk69VH8Y9EPeWF59h2YHdnXedva45NZwAr19REMtGw
	 xv5Oo1412i2nZCaOILsCpoZV0iuThtE5qt0hJ//Rp71kiPw+GK/dvnFoCzUQLD3PTMHNS
	 f848+MLH1rtnfX0sbzlJBfit5lW9Hcos73yLBzjVvTw995xXlPk9Uw0U/JQqsFgtVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSrx4HmN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DC9606A33B
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 14:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSrx4HmN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04601F0093B;
	Fri, 11 Dec 2026 14:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997744;
	bh=DMGMahMIx9kAii2vLNu4bCAthMdTRf7hUvKPWqLoMnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RSrx4HmNP5T+FLxtTIw/h7PkoIqkDBrEFfvKvyB2nmndylVVXUNbgB4pz0LDYLVN7
	 LkC4zHs9oxqm4U+XWp6MiNAWlMi2CQN3CI29hGsfesQT59hklVAW5ag/K7JJIntewf
	 GDz67CPx8bunf3YpwZuOZwoySU717s2lnB9u2Du4BkjIHVKuE2mAxfxLApe5j8534j
	 hP+xyabc0xFUNxxO8S8H/DGnImYe2/0ItA1fSKhWqvMhnRgrazWK1Xc2iLkTGDFuIj
	 NGcpayTvevAXZQ4bipD83UQYJqb5tQNd9xcSdrzLNvnvBPCQjNMdYFb0Gb+HyhHzkJ
	 TY1mMivQwHzig==
Message-ID: <sashiko-outbox-263596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/18] ntfs: zero a partly initialized cluster before
 raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-17-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-17-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 14:02:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: sub-cluster O_DIRECT appends flush zeroed pagecache
  before DIO
- [Medium] ntfs: sub-cluster buffered appends double-zero under
  invalidate_lock
--

commit 092e133c238e6ee93af67d900986e4b819e52a2b
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit changes __ntfs_extend_initialized_size() to also zero the
remainder of the cluster containing old_init_size, up to new_size,
before advancing initialized_size.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 5dabe2854bf74..3050790703200 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2637,9 +2637,19 @@ static int __ntfs_extend_initialized_size(struct i=
node *vi,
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
Does this cause sub-cluster O_DIRECT appends to synchronously write
zeroed page-cache folios to disk right before direct I/O overwrites
the same blocks?

ntfs_file_write_iter() calls ntfs_extend_initialized_size() before
branching on IOCB_DIRECT.  When old_init_size is not cluster-aligned
and that cluster is already allocated on disk, iomap_zero_range()
allocates, zeroes, and dirties folios for [old_init_size, zero_end).

ntfs_dio_write_iter() -> __iomap_dio_rw() -> kiocb_invalidate_pages()
-> filemap_invalidate_pages() then flushes those zeroes to disk via
filemap_write_and_wait_range() and evicts the folios before the direct
write runs.

That doubles disk writes and adds a synchronous I/O round-trip on
every sub-cluster O_DIRECT append, defeats page-cache bypass, and can
fall back to buffered write if invalidation returns -EBUSY.

[Severity: Medium]
Will sequential sub-cluster buffered appends now double-zero through
iomap_zero_range() while holding vi->i_mapping->invalidate_lock
exclusively?

Once a cluster is marked LCN_DELALLOC or allocated on disk, every
subsequent sub-cluster append in that cluster zeroes
[old_init_size, zero_end) before iomap_file_buffered_write() overwrites
the same range.

Each append then takes an extra down_write(&ni->runlist.lock) in
ntfs_read_iomap_begin_non_resident() and an extra folio zero/dirty
pass, and iomap_zero_iter() calls balance_dirty_pages_ratelimited()
under exclusive invalidate_lock, stalling concurrent faults/readahead.

In addition, when an allocated folio was evicted and old_init_size is
not block-aligned, a full-folio overwrite starting at or below
old_init_size starts iomap_zero_range() mid-folio, missing the
__iomap_write_begin() fast path and reading the leading block from disk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D17
