Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759765;
	b=GZvziXVOebe9cO7HzojhgWLp4Q05uTohHndQse0bAsKA4hg9Znzz7IJ3GHG9Ukl2XPPP
	 3Kw9nLKPZpQTwwBHSVc3+sNUE+xP5vGpwaFuLEg8mdpuHeq+yXuMcrhnED8p287+voHS3
	 jwSf/MYrhTat23nLdxwcrTochsWTr4eGGmH54AlE7jDNdI0W9QIoTcWOP/4vHybEXp3Am
	 9v+skwloUaQv7jMrAMUGypfVqahn/aVNlGabVNbyyf00bHqn4txoPNex1Eg2NJREJ5/To
	 Xx1nLu7PExYurE4SfMJIM5nuZBClWq/Fv2QzNlqyR38rAZY2B2PnMCJr1sskzo4gZlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f7Pafq91RbWAf1eCYn4M50IeZXUgBIsiH6Gs5P902Mg=;
	b=eIjGAKWxq3+hLwwMFn8ScnsGM62e/xkNYgxLuKxrKE0KQNHwbX4Xu6+tJ5iydrtGXg9b
	 fIbHZM1wAOejDqiZqYbC0+BCh9YLBkkLIHhacPlXWs7ieuli+/fkWsb0WR+ghnckeA03d
	 Z7lefK7mhAww6seCKJpGeTW+vo7eGXK5SSPVvoYbEw6U9M5L+1xJQlxBCsMH71j2FuhhI
	 kmLW+vtLDz98tud6w72mWLyYOvqqUH0Yc3lKvay3cQZXpwqNL1CsCSlmzA4soqTIyp5US
	 4lj7fRNwRe9Kdmn2b0MT9AIaxaS4tL/FB0p0yDwjn2C+6BZqFE4wfmNESVssAgN9GaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZB/5jfmp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366DD606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZB/5jfmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50AE1F0092B;
	Tue,  8 Dec 2026 19:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759765;
	bh=f7Pafq91RbWAf1eCYn4M50IeZXUgBIsiH6Gs5P902Mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZB/5jfmpNaVrTWBgn40UnWtDFyd7/xLm/d+yyj25h706bjamVWG/zJeZC2psvVZbz
	 9g1MutUmrFA0XZXZAKZJOQqmBgOSKa30pKMBv/nwhYJUGfQZAj02yVbVSOxY4LO9Bu
	 bvUGHSWkEcYS9Elcx1/fgdYX9UT/ggRT+exxDwDF5vvNlMFSbedLmjVG8mP6IIZQBg
	 9h8zWEH4jrW9qutaVsthG0SxxBwrKpN9uW9avM1GyXVeijeGqHbZLyMltmjbNtnoXS
	 jOTa0WXyRzbxzMif8BC/Zp2rg40yGja3hF85r9eleyNNuRG3inWE5/ldQpn4IkER0U
	 TBOV3T/sAIqGQ==
Message-ID: <sashiko-outbox-257368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/17] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-14-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-14-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:56:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] ntfs: TOCTOU in writeback dirty scan allocates unzeroed
  cluster on zero fail
- [High] ntfs: signed min_t(loff_t, ..., ULONG_MAX) disables scan bound
  on 64-bit
- [Medium] ntfs: repeated per-page xa_get_mark() rescans in delalloc
  writeback
- [Medium] ntfs: unconditional per-folio size_lock in put_folio() on
  mapped writes
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
- [Medium] ntfs: unlocked 64-bit ni->initialized_size access can tear on
  32-bit
--

commit 33801100f4febe1f14ea7fbd3d4a44196ae99265
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit tracks the uncopied byte range of an in-progress buffered write
in ntfs_inode and bounds delalloc writeback mappings to contiguous dirty
folios and copied clusters so concurrent readers cannot observe stale data
from clusters whose data has not been copied yet.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 5d1ece5b50a57..4b49ea43288c8 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -61,6 +124,18 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  				    offset2,
>  				    folio_size(folio));
>  	}
> +	/*
> +	 * [pos, pos + len) is copied and dirty.  Only the copy moves the
> +	 * range: zeroing runs inside ->iomap_begin() of the write too, before
> +	 * the copy reaches the cluster it zeroes.
> +	 */
> +	if (copy && len) {
> +		write_lock_irqsave(&ni->size_lock, flags);
> +		if (ni->uncopied_start < ni->uncopied_end &&
> +		    pos <=3D ni->uncopied_start && ni->uncopied_start < pos + len)
> +			ni->uncopied_start =3D pos + len;
> +		write_unlock_irqrestore(&ni->size_lock, flags);
> +	}

[Severity: Medium]
Does this need to acquire write_lock_irqsave(&ni->size_lock, flags) on every
4 KiB folio of a buffered overwrite when no uncopied delalloc range is acti=
ve?

Both buffered write paths in fs/ntfs/file.c use ntfs_iomap_copy_ops, so even
overwrites of already-allocated IOMAP_MAPPED extents take size_lock exclusi=
vely
per folio and dirty cacheline 0 of struct ntfs_inode (shared with state and
vol) against concurrent readers.  Since inode_lock() serializes buffered
writers and only the writer updates uncopied_start and uncopied_end, checki=
ng
ni->uncopied_start < ni->uncopied_end before locking avoids this on mapped
overwrites.

[ ... ]

> @@ -109,9 +199,21 @@ static bool ntfs_iomap_valid(struct inode *inode, co=
nst struct iomap *iomap)
>  	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
>  		return true;
> =20
> -	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	start =3D iomap->offset;
> +	/*
> +	 * Writeback may allocate the clusters this write has copied into
> +	 * already; only those from the one the copy is in on matter.
> +	 */
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	if (ni->uncopied_start < ni->uncopied_end &&
> +	    ni->uncopied_start > start)
> +		start =3D ni->uncopied_start;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	vcn =3D ntfs_bytes_to_cluster(vol, start);
>  	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
>  						  vol->cluster_size));
> +	if (vcn >=3D end)
> +		return true;
>  	down_read(&ni->runlist.lock);

[Severity: Medium]
Once writeback allocates an already-copied prefix cluster and bumps
ni->alloc_seq, doesn't the validity_cookie fast path stay broken for every
remaining folio of this mapping?

ntfs_attr_map_cluster() unconditionally increments ni->alloc_seq, while
ntfs_iomap_valid() now returns true without updating the const
iomap->validity_cookie, so every subsequent 4 KiB folio of a large buffered
write falls back to taking size_lock and runlist.lock and walking the runli=
st,
stalling behind writeback's down_write(&ni->runlist.lock).  Skipping the
alloc_seq bump when the allocated range lies strictly below
round_down(ni->uncopied_start, cluster_size), or caching the last validated
sequence on ni, would preserve the lockless fast path.

[ ... ]

> +static loff_t ntfs_dirty_range_end(struct address_space *mapping,
> +				   struct folio *folio, loff_t end)
> +{
> +	pgoff_t index =3D folio_next_index(folio);
> +	pgoff_t last =3D min_t(loff_t, DIV_ROUND_UP(end, PAGE_SIZE), ULONG_MAX);

[Severity: High]
On 64-bit kernels, doesn't min_t(loff_t, ..., ULONG_MAX) cast ULONG_MAX to
-1LL and set last unconditionally to ULONG_MAX?

Because end > 0, DIV_ROUND_UP(end, PAGE_SIZE) is always greater than -1LL,
so the scan ignores NTFS_WRITEBACK_MAP_MAX and the run-end/uncopied bounds
and walks every contiguous dirty folio to the end of the file on every
non-allocated mapping miss, reintroducing the O(N^2) fsync slowdown describ=
ed
in the commit message.  Using min_t(u64, DIV_ROUND_UP(end, PAGE_SIZE),
ULONG_MAX) avoids the signed cast while keeping the 32-bit clamp.

> +
> +	while (index < last &&
> +	       xa_get_mark(&mapping->i_pages, index, PAGECACHE_TAG_DIRTY))
> +		index++;
> +	return min_t(loff_t, (loff_t)index << PAGE_SHIFT, end);
> +}

[Severity: Medium]
Even with last fixed, can this per-page xa_get_mark() loop (and the one in
ntfs_writeback_cluster_end()) cause heavy rescanning on fragmented volumes?

Each xa_get_mark() call enters rcu_read_lock() and descends the XArray from
the root instead of advancing sequentially with a single XA_STATE.  Because
ntfs_attr_map_cluster() passes is_contig =3D true to ntfs_cluster_alloc(),
fragmented free space returns one short physical extent per call, and
ntfs_writeback_range() does not cache the scanned dirty boundary across
extents, rescanning up to 16 MiB (4096 pages) from scratch on every fragmen=
t.

> +
> +/*
> + * With clusters larger than a page, a cluster can be only partly dirty =
while
> + * a buffered write is still copying into it.  Return where the mapping =
for
> + * the folio at @offset should end so that writeback does not allocate a
> + * partly dirty cluster other than the folio's own, and set @zero when t=
he
> + * folio's own cluster has folios below initialized_size that are not di=
rty:
> + * it then has to be zeroed on disk before it is mapped.
> + */
> +static loff_t ntfs_writeback_cluster_end(struct inode *inode,
> +					 struct folio *folio, loff_t offset,
> +					 loff_t end, bool *zero)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	u32 cs =3D ni->vol->cluster_size;
> +	loff_t cstart =3D round_down(offset, cs);
> +	loff_t cend =3D cstart + cs;
> +	loff_t init =3D round_up(ni->initialized_size, PAGE_SIZE);

[Severity: Medium]
Can reading 64-bit ni->initialized_size here without ni->size_lock (and in
ntfs_uncopied_limit() while ntfs_attr_set_initialized_size() writes it
without size_lock) tear on 32-bit architectures?

When ni->initialized_size crosses a 4 GiB boundary during a concurrent writ=
e,
writeback can observe a torn smaller value such as 0, causing
end < min(cend, init) or cstart < ni->initialized_size to evaluate false and
skip on-disk zeroing of a partly dirty cluster, exposing stale data.

[ ... ]

>  static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
>  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
>  	if (offset < wpc->iomap.offset ||
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length) {
> +		struct inode *inode =3D wpc->inode;
> +		loff_t end =3D NTFS_I(inode)->allocated_size;
> +		int ntfs_iomap_flags =3D NTFS_IOMAP_FLAGS_WRITEBACK;
> +		bool zero =3D false, zero_partial, allocated;
>  		int error;
> =20
> -		error =3D __ntfs_write_iomap_begin(wpc->inode, offset,
> -				NTFS_I(wpc->inode)->allocated_size - offset,
> -				IOMAP_WRITE, &wpc->iomap,
> -				NTFS_IOMAP_FLAGS_WRITEBACK);
> +		end =3D ntfs_writeback_run_end(inode, folio, offset, len, end,
> +					     &zero_partial, &allocated);
> +		/* an allocated run is mapped whole, nothing gets allocated */
> +		if (!allocated) {
> +			end =3D offset + min_t(u64, end - offset,
> +					     NTFS_WRITEBACK_MAP_MAX);
> +			end =3D ntfs_dirty_range_end(inode->i_mapping, folio,
> +						   end);
> +			end =3D ntfs_writeback_cluster_end(inode, folio, offset,
> +							 end, &zero);
> +		}
> +		if (zero || zero_partial)
> +			ntfs_iomap_flags |=3D NTFS_IOMAP_FLAGS_ZERO_NEW;
> +		error =3D __ntfs_write_iomap_begin(inode, offset, end - offset,
> +						 IOMAP_WRITE, &wpc->iomap,
> +						 ntfs_iomap_flags);

[Severity: Critical]
Can a hole punch and failed buffered write between the dirty-folio scan here
and down_write(&ni->runlist.lock) in ntfs_write_da_iomap_begin_non_resident=
()
cause writeback to allocate a partly zeroed cluster without zeroing it on
disk?

With 64 KiB clusters, initialized_size at 128 KiB, and clusters 0 and 1 as =
one
contiguous LCN_DELALLOC run with all 32 folios dirty:

CPU0 (writeback on folio 0)         CPU1
ntfs_writeback_range()
  ntfs_writeback_run_end()
  ntfs_dirty_range_end()
  ntfs_writeback_cluster_end()
  /* end =3D 128 KiB, zero =3D false */
                                    fallocate(PUNCH_HOLE | KEEP_SIZE,
                                              64 KiB, 64 KiB)
                                      /* evicts folios 16..31,
                                         punches cluster 1 to hole */
                                    pwrite(fd, buf, 4 KiB, 64 KiB)
                                      ntfs_write_simple_iomap_begin_...()
                                        /* cluster 1 -> LCN_DELALLOC */
                                        ntfs_set_uncopied(64K, 68K)
                                        ntfs_zero_range(64K, 64K)
                                          /* dirties folio 16, fails
                                             with -EINTR on folio 17 */
                                        __ntfs_write_delalloc_release()
                                          /* keeps cluster 1 delalloc */
                                        ntfs_set_uncopied(0, 0)
__ntfs_write_iomap_begin()
  down_write(&ni->runlist.lock)
  ntfs_uncopied_limit()
    /* uncopied cleared: no limit */
  ntfs_attr_map_cluster(...,
    zero_new =3D false)               <-- allocates unzeroed cluster 1

Because ntfs_write_delalloc_punch() rounds the clean tail offset up to the =
end
of the cluster, cluster 1 stays LCN_DELALLOC with folios 17..31 absent from
the page cache, and ntfs_write_simple_iomap_begin_non_resident() clears
uncopied_start and uncopied_end on error.  When
ntfs_write_da_iomap_begin_non_resident() takes runlist.lock, it only re-che=
cks
ntfs_uncopied_limit() without re-validating dirty-folio coverage, so
ntfs_attr_map_cluster() allocates cluster 1 with zero_new =3D false and
permanently exposes up to 60 KiB of stale data from deleted files to reader=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D14
