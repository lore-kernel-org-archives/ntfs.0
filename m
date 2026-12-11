Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028075;
	b=HG9xQgod1sRW6eUwOCRbLODLjXkpfkjFi9GfyAkPhm5VBPqHqX7QtiAWAPnU+Wh0yaHI
	 sH9S7D6uKiqV0utFczrghgqrJIKcSY5sU5/CbZLl8QCujT+Do+T3Dr/wppsNAXgXS3kv0
	 HfE3SRHZZyYLTMbYuMlz5ACj5fvnDkZzPbjWEv1A7ydCOC68nIyOWEDe2y8pxdtrMNMYA
	 m0FK/YeUitwDw/izeM58NNqQwrZokz1H3SorWuy1xpKbUDmbBqtyZYU5hxTQRQAWixfvU
	 OAO6DYjdzu2D0oyePWNzG16xJAFXglaGXjeo0qY/sNQl+Rxz0S2iWb67twdQsxHd6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=89U2vL3ahHS0Wov4pkDte3+PhDpn0SFI4J6fyA2J0hc=;
	b=amvxNKJgVA0ldZGY+2MviGLXnNppO/Cqjd1Gd/CkFjMsSXfXwmJHCjHg+qHZxfyJfKOY
	 6JmIBbWck5NiR+jvBeu+0CLGhEVWvFTFfyf+23m503ldWWsuHHcEGVdcHKiEZKjP4dxK4
	 eLCtXoUIFTOal//P2PAWTquK589Am94mglFt2iBlt2Q94enxREStKmrAg6Vhq8A0dkX0n
	 ZjnjwkV15yKpNAKo0P7gBfMbgv2B2uHSv/3qaSMPrX/YB6PeWt8eiTniEnKSGmHf5We3G
	 /ZepZM4aRo/lcHH9y2npduj+8+JfNfDFpGs8OLUfAl0utD+D1p7XWZtZbbHK7/LzSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOzAhlw3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090FD606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOzAhlw3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7891F01562;
	Fri, 11 Dec 2026 22:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028074;
	bh=89U2vL3ahHS0Wov4pkDte3+PhDpn0SFI4J6fyA2J0hc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOzAhlw301ZIDb5wDMWaZCUMI8vhqLxWJ+BLTSKus6qGQXHv03RLd4bfRUPQvy0vW
	 odIHxMMO14xGWOOuel5K2UqLtOCd6iIvoGJTC6NI8X7JiyR13Wc2iPWxFXZKc53qjJ
	 GjsfN0U4oKBjQeKKbfj+VJVBEuXWSMHJZaQRecgKn2DuN4vtQJ2VLy3ytrI2G8hDcl
	 tI3+Pb1mleCSdGK8yU2FTRH26NgqsipvHYxyOi5eNYZ/YS+rHsp5fAGmaP5DEaQW1T
	 3vUoiacGAV6w1vLJGpjhn0rGsk76EQ0wrJKUoL45Dp0vqGRB5t8qyYFEmPI3+UeCp4
	 UKhhEPo9MNJ2g==
Message-ID: <sashiko-outbox-264676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/18] ntfs: zero the rest of a new cluster after a
 short buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-10-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-10-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:27:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: ntfs_write_delalloc_release() skips tail zeroing on
  0-copy and delalloc
- [High] ntfs: truncate_pagecache_range() discards dirty zeroes on
  allocated cluster
--

commit 49d4f9972f7316e95c77b34a7af78a7a3a8e6433
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the rest of a new cluster after a short buffered write

This commit marks delalloc mappings created from holes in
ntfs_write_simple_iomap_begin_non_resident() and zeroes or dirties the
unwritten tail of the last cluster in ntfs_write_delalloc_release() after a
short buffered write.  It also uses ntfs_zero_range_unkillable() for edge
zeroing and truncates zeroed folios on error when vol->cluster_size >
PAGE_SIZE.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index ed4c08faeb60d..5c2911d2cb08e 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -522,9 +523,23 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
> =20
>  			if (err) {
>  				/*
> -				 * Nothing will be copied: drop the delalloc
> -				 * clusters that no zeroed folio covers.
> +				 * Nothing will be copied.  The zeroing can
> +				 * still fail part way (ENOMEM).  Drop the
> +				 * folios it zeroed, which hold nothing but
> +				 * zeroes of the former hole, so that no
> +				 * delalloc cluster is left zeroed in part,
> +				 * then drop the delalloc clusters.  A cluster
> +				 * no larger than a page is zeroed in one
> +				 * folio, whole or not at all.
>  				 */
> +				if (vol->cluster_size > PAGE_SIZE) {
> +					u32 cs =3D vol->cluster_size;
> +					loff_t last =3D round_up(offset + iomap->length, cs) - 1;
> +
> +					truncate_pagecache_range(inode,
> +								 round_down(offset, cs),
> +								 last);
> +				}
>  				__ntfs_write_delalloc_release(inode, offset,
>  							      iomap->length, 0,
>  							      IOMAP_WRITE,

[Severity: High]
Can truncate_pagecache_range() discard dirty zeroed folios on a cluster that
concurrent writeback has already allocated on disk?

CPU0 (buffered write)                 CPU1 (writeback)
ntfs_write_simple_iomap_begin_non_resident()
  hole -> LCN_DELALLOC
  ntfs_zero_range()
    zero & dirty folios 0..k
                                      writeback folio 0
                                        allocate cluster on disk (unzeroed)
                                        write folio 0 only
    folio k+1 fails (-ENOMEM)
  truncate_pagecache_range()          <-- cancels dirty folios 1..k
  __ntfs_write_delalloc_release()
    ntfs_attr_punch_delalloc()        <-- skips allocated cluster

Because writeback takes neither i_rwsem nor invalidate_lock, it can allocate
the delalloc cluster while ntfs_zero_range() is still zeroing its folios.  =
If
writeback writes only a subset of the dirtied folios without zeroing the re=
st
of the cluster on disk (for example a partial sync_file_range() on a 64 KiB
cluster straddling ni->initialized_size), and ntfs_zero_range() then fails
with -ENOMEM on a later folio, truncate_pagecache_range() cancels the dirty
bits and evicts the remaining unwritten zeroed folios.

__ntfs_write_delalloc_release() -> ntfs_attr_punch_delalloc() then skips the
cluster because its runlist entry is no longer LCN_DELALLOC, leaving it
mapped on disk with unzeroed stale data readable below ni->initialized_size.
Should the error path only truncate folios in clusters that are still
LCN_DELALLOC?

[ ... ]

>  static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
>  					loff_t length, ssize_t written,
>  					unsigned int flags, struct iomap *iomap)
>  {
> +	struct ntfs_volume *vol =3D NTFS_I(inode)->vol;
> +
>  	filemap_invalidate_lock(inode->i_mapping);
> +	/*
> +	 * A copy that stopped inside a cluster which was a hole leaves the
> +	 * rest of that cluster neither written nor zeroed, but writeback
> +	 * allocates the whole cluster and writes only the dirty blocks, so
> +	 * the old contents of the cluster would show through.
> +	 */
> +	if (written && iomap->flags & NTFS_IOMAP_F_WAS_HOLE) {
> +		loff_t start =3D pos + written;
> +		loff_t end =3D min_t(loff_t, round_up(start, vol->cluster_size),
> +				   i_size_read(inode));
> +		int err =3D 0;
> +
> +		if (end > start)
> +			err =3D ntfs_dirty_cluster_tail(inode, start, end);

[Severity: High]
Can skipping ntfs_dirty_cluster_tail() when written =3D=3D 0 or when
NTFS_IOMAP_F_WAS_HOLE is unset still leave unzeroed stale disk data in a
delalloc cluster?

When copy_folio_from_iter_atomic() copies 0 bytes into an already-uptodate
folio (for example when the user buffer is unmapped after fault-in),
__iomap_write_end() still marks the folio dirty while leaving written at 0:

fs/iomap/buffered-io.c:__iomap_write_end() {
    ...
	if (unlikely(copied < len && !folio_test_uptodate(folio)))
		return false;
	iomap_set_range_uptodate(folio, offset_in_folio(folio, pos), len);
	iomap_set_range_dirty(folio, offset_in_folio(folio, pos), copied);
	filemap_dirty_folio(inode->i_mapping, folio);
	return true;
}

If folio->private is NULL (e.g., when sector_size =3D=3D PAGE_SIZE or after
iomap_release_folio() frees the ifs on a clean uptodate folio),
__ntfs_write_delalloc_release() keeps the cluster because folio 0 is dirty,
while the written check here skips ntfs_dirty_cluster_tail().  When
vol->cluster_size > PAGE_SIZE, writeback then allocates the whole cluster
without zeroing the remaining folios, exposing stale disk data below
ni->initialized_size.

A subsequent write into a cluster left partially dirty and LCN_DELALLOC
(from the 0-copy path above or after a prior ntfs_dirty_cluster_tail()
-ENOMEM) also maps it with lcn =3D=3D LCN_DELALLOC, leaving IOMAP_F_NEW and
NTFS_IOMAP_F_WAS_HOLE unset in ntfs_write_simple_iomap_begin_non_resident().
ntfs_buffered_write_iomap_end() then skips ntfs_write_delalloc_release(), so
a sub-folio write on the last folio leaves its remaining blocks clean in ifs
and unzeroed on disk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D10
