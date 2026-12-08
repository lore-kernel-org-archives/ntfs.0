Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759017;
	b=yBbmk04Tj2mWSQSJdm03+8tRv7W6Nwfld/kyCNIF8p6s+n0wUJPZAzM1S/b8JdQ2omB8
	 06XIEvqW3s/DEeskCu5CFL2G5tQx1vg8HdPtt4EtVUKUZqMvDzV9LFm7gq+05bO/HEr3v
	 rCThnEcTRSk+Ezluk/LmIZ4WViKp5oozbc3W9umRCxX/ceUub5DMzCd1DPyPyubUK4Rc1
	 9i0EucDdpTeYg3kbr6hWzDpUN1envso5nr80pxFVNOubQkRnuL7wO3as7TH+iN68dtG4A
	 oDYXw9PrpjO9Lg0D7g61PVNWVDtwh9hvdt71z2P8VJRDymNP+d1YXaNaVvVvqSv0NyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HdPLYMexrKN+AInil7XmyKVfwmv1Q/G+bE0Syyvo5Fw=;
	b=GuhzNdmZSEaAEbtYiIWj1MtglWHfX3WxjO0kUHVIGiJpmONE+FEams+7LCkwneiXNiib
	 E9pvaShSSEDf/N7bR/2NVqosAAV1/AX6sYLXBNnTXT0gRJMw94CwjG3/EElceHSNcOZ2+
	 U/M7fgVUm5XLz9amtu2QxyKGCJ4m9OxRW/iXXb1k19DiK3wxnTaDHzbHpF73TObEq6+Vn
	 MvYssM67GuqIyaBKAjlsfS9tnXi1VtWZ9Gjd7u3YprHmZ8/zMbCHCCqd6GnXC5/dKwRPX
	 qRskSxMVus55UJ3SBl3lg/WYtDljuOqYbSrJhUXQ2GYwTVbxMhrkN+OERFHALzV4v5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVHULmHD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF3F606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVHULmHD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A481F0092B;
	Tue,  8 Dec 2026 19:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759016;
	bh=HdPLYMexrKN+AInil7XmyKVfwmv1Q/G+bE0Syyvo5Fw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FVHULmHDZUPTKhelTTrrlbBYXsvNuQBdOV+/Iouf4wWTSqCMtZ6ME4Q/FezMPTvL/
	 OyfvxON7j5oqJTNv+ewNp27/g2SMvCvIxOYXQxKqzVXpApy4FaPIYJe44eMVtQG0cS
	 7kn63tpmp+omKg6uUAMvpYuxBZ55Fo4OqWazhHLVbmTuaiBagY7GU7cJTt71N7Vjfl
	 plqrWCxY3LNnqowMcx805ny3GieQyyEXmYjuKT/knbReGdxu6WgChNoUABop+XsSDX
	 rvbpd8KTO7BLk8yPp5UqyxMqL7xm+sgddhgESXGnWcWl0W9YhWPh4TEQAssppWMrrP
	 VefIi34qg5fhA==
Message-ID: <sashiko-outbox-257348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/17] ntfs: zero a partly initialized cluster before
 raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-17-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-17-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:43:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: sub-cluster O_DIRECT appends flush zeroed pagecache
  before DIO
- [Medium] ntfs: sub-cluster buffered appends double-zero under
  invalidate_lock
--

commit 16812d62622db6c931d1c7563fbfc9a80b8c9994
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit changes __ntfs_extend_initialized_size() to zero from
old_init_size through the end of its cluster (capped at new_size) before
advancing initialized_size, even when the write starts at or below
old_init_size.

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
Does this force a synchronous page-cache writeback before every sub-cluster
direct I/O append?

ntfs_file_write_iter() calls ntfs_extend_initialized_size() before checking
IOCB_DIRECT.  When a sequential direct I/O append starts at an unaligned
old_init_size in an already allocated cluster (such as 4 KiB appends on
64 KiB clusters), iomap_zero_range() allocates, zeroes, and dirties
page-cache folios covering the write range.

Immediately afterward, ntfs_dio_write_iter() -> __iomap_dio_rw() ->
kiocb_invalidate_pages() synchronously writes those zeroed folios to disk
and evicts them before direct I/O overwrites the same blocks, doubling disk
writes and I/O round-trips with page-cache churn on each sub-cluster append.

[Severity: Medium]
Can this double-zero the page cache and stall concurrent page faults on
sub-cluster buffered appends?

After the first write to a cluster allocates it or marks it delayed
allocation, each subsequent sub-cluster buffered append runs
iomap_zero_range() while ntfs_extend_initialized_size() holds
vi->i_mapping->invalidate_lock exclusively.

Each append zeroes folios that iomap_file_buffered_write() immediately
overwrites and takes down_write(&ni->runlist.lock).  iomap_zero_iter() also
calls balance_dirty_pages_ratelimited() under exclusive invalidate_lock,
which can sleep under dirty throttling and stall page faults and readahead.

Also, for an evicted allocated folio with an unaligned old_init_size, a
full-folio overwrite starting below old_init_size misses
__iomap_write_begin()'s full-folio bypass during iomap_zero_range(),
forcing a synchronous disk read of the leading partial block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D17
