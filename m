Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012213;
	b=KHuaT7TMWD3I+G8V6ETIFIO2fEWBTG0OPVctfQIaf5HviS5pcQ6N5pFMfh9RJGudNgWY
	 c9yOOA7az+2hmL12cl2XoiQVXYCrob9wmB95OckT2o2iQjnG8BpK7x5q5LZyGieQmsZwk
	 AY+jSl6499JQnZVWWpQsGnxiZsVbcKsYUEGIqNQpp6WbkDnDGrxZPMZzOf8zX2L31JUDw
	 qAqJrC5r6pUubxH+AtCxz8sVtt66QONb4v+bJHG1Ckv3xLYUyI2VUp6gdJlnQCt4n3V3b
	 jNwqLjoxzERkSEMCp9Q81WBf4NLLhsW7KHjSFmhqeumS5AE0yMDUNyBTM3RKIIECyoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o+20O1XOM6p2jHKonzCmvIvBiG4HEqSHWS9iaUMRdXg=;
	b=LIi5T52JzllpGsyG0Nbck8pa3f8mm1+rt2YtxWia9yQ5doFlaRD+hyQFGv2bfv6cX2uw
	 qsAlvEJ68BL0Us4l0x2oqYmQIwfaFAauvxrcqmMRAua19LtHABNWIRuQ1xbHX7RIVZ6+s
	 PujXmnvcvPbI9ZwW1d24H4PLVhLg8tVUK9Vhs9WBbkMKBZ89BRE52Rrq+tDG6Ybc/OVhi
	 NARyBSAe0Q0v+Oze5VjxLciwfhFcB0r6fjeoMkxjbnXnB0+MXagT1xLFWTuPS/SSFHg16
	 AmWrKE54if7L9MnR6Uck8/ytZfTFU+GZDokyZTzV/giarGnFOaPcXW9a2D1Q9i2M5Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odUgNBHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12165606A336
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odUgNBHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FF81F000D9;
	Wed, 23 Dec 2026 07:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012212;
	bh=o+20O1XOM6p2jHKonzCmvIvBiG4HEqSHWS9iaUMRdXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=odUgNBHvkYDmapEadtObwuztMkubWAx9wYLik2n9iGfNrRUBzjqm+C0m7qp5kkjT0
	 RD3XfuoMfwm54idvk3KnuraNR5dk1noEWhPTN54XbU+enD+qzoHe8QpCCJebDJgszl
	 hUTbLCa1dbJ9ufCYluC8g3rCSOeVAi2UPq8tZGwPFVt9tfxPaI1ymx33dP6u07PY0V
	 C9f9htpcb5RoB/E03k9WyeDtLSGz2CiQpXHcKbn43XaKhGz0wBrNipgHbbQ6EInkCA
	 1B+n7zDku5AYk1cDjlJa32wtRBHjgjj/XY15Oj/qLlciCQbaDHVnMxnAw6IVR7wJCN
	 JkP1b8gUlS3oA==
Message-ID: <sashiko-outbox-285742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/10] ntfs: invalidate the page cache before
 fallocate changes the extents
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223071424.2567274-10-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
 <20261223071424.2567274-10-baolin.liu@linux.dev>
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
Date: Wed, 23 Dec 2026 07:50:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: missing NInoNonResident() check causes -EBUSY in
  collapse/insert range
- [Medium] ntfs: collapse/insert range skips invalidation when offset >=3D
  old_size
- [Medium] ntfs: collapse/insert range caps pagecache invalidation at
  old_size
--

commit 014a66790c545dad7234f0ec67a90a94b10fcb42
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: invalidate the page cache before fallocate changes the extents

This commit replaces truncate_pagecache() with
invalidate_inode_pages2_range() in ntfs_punch_hole(),
ntfs_collapse_range(), and ntfs_insert_range() so fallocate fails with
-EBUSY instead of modifying extents under a dirty folio.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 40ad460148341..90cf8ffb45f23 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1507,6 +1507,22 @@ static int ntfs_allocate_range(struct ntfs_inode *=
ni, int mode, loff_t offset,
>  	return err;
>  }
> =20
> +/*
> + * Drop the page cache over [@offset, @end) before the extents of @vi ch=
ange.
> + * The caller holds the inode lock and the invalidate lock and has writt=
en
> + * the range back, but a GUP pin holder can dirty a folio again with nei=
ther
> + * of them.  truncate_pagecache() keeps a dirty large folio that straddl=
es
> + * @offset, zeroed from @offset on, and reports nothing; writeback would=
 then
> + * write it over the changed extents.  Invalidation removes whole folios,
> + * changes no data and fails with -EBUSY when a dirty folio has to stay.
> + */
> +static int ntfs_invalidate_pagecache(struct inode *vi, loff_t offset,
> +				     loff_t end)
> +{
> +	return invalidate_inode_pages2_range(vi->i_mapping, offset >> PAGE_SHIF=
T,
> +					     (end - 1) >> PAGE_SHIFT);
> +}

[Severity: Medium]
Can ntfs_invalidate_pagecache() skip invalidation or shift a negative
value when ntfs_collapse_range() or ntfs_insert_range() runs at an offset
past old_size?

Both callers validate offset against ni->allocated_size rather than
old_size and flush writeback to LLONG_MAX, so FALLOC_FL_KEEP_SIZE
preallocation lets offset_down >=3D round_up(old_size, PAGE_SIZE).  That
passes start > end to invalidate_inode_pages2_range(), which returns 0
immediately in xas_find() without inspecting any folio.

With large folios enabled by commit "ntfs: enable large folios for
ordinary files", a GUP-pinned dirty large folio that survived an earlier
ftruncate() can still span [offset_down, ni->allocated_size).  Skipping
invalidation lets extents be collapsed or shifted underneath it, leading
to stale reads and data corruption on writeback.

In addition, when old_size is 0 on a preallocated file, round_up(0,
PAGE_SIZE) is 0 and (end - 1) >> PAGE_SHIFT performs a signed right shift
on -1LL.  Invalidating through the end of the mapping (or at least
ni->allocated_size) avoids both issues.

[ ... ]

> @@ -1617,7 +1655,10 @@ static int ntfs_collapse_range(struct ntfs_inode *=
ni, loff_t offset, loff_t len)
>  	if (err)
>  		goto out;
> =20
> -	truncate_pagecache(vi, offset_down);
> +	err =3D ntfs_invalidate_pagecache(vi, offset_down,
> +					round_up(old_size, PAGE_SIZE));
> +	if (err)
> +		goto out;

[Severity: Medium]
Does ntfs_collapse_range() (and ntfs_insert_range()) need a
NInoNonResident(ni) check before calling ntfs_invalidate_pagecache()?

On a small resident file whose folio 0 was dirtied through a MAP_SHARED
writable mapping, ntfs_writepages() returns 0 without cleaning it.

Calling FALLOC_FL_COLLAPSE_RANGE or FALLOC_FL_INSERT_RANGE at offset 0
passes offset >=3D ni->allocated_size and then fails persistently with
-EBUSY (even after munmap() and fsync()) instead of returning -EINVAL or
-EOPNOTSUPP.

[ ... ]

> @@ -1674,7 +1715,10 @@ static int ntfs_insert_range(struct ntfs_inode *ni=
, loff_t offset, loff_t len)
>  	if (err)
>  		goto out;
> =20
> -	truncate_pagecache(vi, offset_down);
> +	err =3D ntfs_invalidate_pagecache(vi, offset_down,
> +					round_up(old_size, PAGE_SIZE));
> +	if (err)
> +		goto out;

[Severity: Medium]
Should ntfs_insert_range() (and ntfs_collapse_range()) invalidate through
the end of the mapping instead of stopping at round_up(old_size,
PAGE_SIZE)?

Because offset is checked against ni->allocated_size rather than
old_size, FALLOC_FL_KEEP_SIZE preallocation allows offset_down >=3D
round_up(old_size, PAGE_SIZE) while old_size > 0.  Then start > end makes
invalidate_inode_pages2_range() return 0 without touching any folio.

If a prior ftruncate() left a GUP-pinned large folio straddling old_size
unsplit in the page cache, inserting a hole and raising i_size over it
exposes stale data instead of zeroes even if the folio is now clean.  If
the pin holder re-dirties it, writeback overwrites the inserted hole.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223071424.2567=
274-1-baolin.liu@linux.dev?part=3D9
