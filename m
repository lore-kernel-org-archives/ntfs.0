Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029233;
	b=26aPeERab9PceSYJGVBm1anqMBDv+JNm4C069FwUlCjxUWjXaqM21YAvyFMFxq7tWaxg
	 onVcVVElG3ZHKRmXZ9MUKs5daLojNrcr0aQBAajB2J3uAUoEvKtk609woUP9Gp27+O5AK
	 4iSllIjQ2UNjdNcBhMoEJ+TVTpPVdx/WLVuI9Sfu+/Rup3WBnnl3DU9medFuADLft8WTg
	 MyRV658VcU5LV+L5tZmTkGzAPMo776vi4WMMtLZuZ+LdjXxrNHjEMXjuX7d4C9BP34l8m
	 pbjvx1ZC5UUJzQtbVzbNTzvgs5bJSaS7sc8tOnuXtbNoy/6XER+f+qm86qmLv72LC3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eac1wn9jz/hiO3aO4Bno+J+9aE7snF8SfAhEREMqO5E=;
	b=o1MbJPhgWqwvDgTG25CK8413H6cbRRvXOXTYEJTr3deTHgB2MKI/U8K3oQfpOs6ux9Nr
	 gVK/2weGxr7mrl79Na8380CZ2xszoKvAjiujWWZ2+sm6+F6X6tq5yjFeTztRgQgCXF5Qk
	 pUGowk8/swR+wuWSc6RDmOY8SvKdee/p7vnEitX8vxmdE98TVF4HzW58TY6yna4HTZHKC
	 shTxdcPgGkjKXK/Q2k0TSriXj/rEaZCnx5EALx+5l0Qn5PuzYlLJfg5t1C4SLANSu//Ry
	 90ijN5GSUl3xYSsTDjUjkiGYSWZtkXgHTFrQGOhFh5xLaaFTw+kpav3JgUxZG2F2y6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNpHvsr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6A9606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNpHvsr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9673D1F01562;
	Fri, 11 Dec 2026 22:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029233;
	bh=eac1wn9jz/hiO3aO4Bno+J+9aE7snF8SfAhEREMqO5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FNpHvsr95Z5tTUX6KeudrmV94WBMnq3cb87XnIWYxbW5ar8LRVE4VzEuuqEg89tle
	 SMaRqJjt2GCBlsoBbeHwSXDK8yn6SVLDom1UQxIsOPh7jwYBFfddCqL8GOye305tuA
	 Ig1ewLAc1FcfkU1tMTU/f4bLZ5Lny6U5yCkU4tQ1zZ0PHm9/eIXG0gSG41uNTT3SEC
	 BYEbz7AoF8nOVCaNauOF7qNibkc/mGrleqMqdX5BwaP0tv2wYluejSYowOktoOb0Bd
	 q3VFfV/5jBhtGn47fDmB4/bCZ9ykpA0sWVrKJCHz15OS+e88zqKyimIn/LBd7fAhrd
	 go2PG+VQDtTHA==
Message-ID: <sashiko-outbox-264696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/18] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-14-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-14-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:47:13 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: stale ctx->dirty_end in ntfs_dirty_range_end() skips
  cluster zeroing
- [Medium] ntfs: TOCTOU in writeback scan allocates unzeroed delalloc
  cluster
- [Medium] ntfs: unsynchronized 64-bit ni->initialized_size reads in
  writeback can tear
- [Medium] ntfs: unconditional per-folio size_lock in put_folio() on
  buffered writes
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
--

commit 5cc95ea70b595902fcad4c2c4fd9946f386ab66c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit limits writeback cluster allocation to contiguous dirty folios
and tracks the uncopied range of an in-progress buffered write so writeback
does not allocate uncopied delalloc clusters or expose stale disk data.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 9bfb0c1b18235..c5f5dcfd80580 100644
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
>  	folio_unlock(folio);
>  	folio_put(folio);
>  }

[Severity: Medium]
Does ntfs_iomap_put_folio_non_resident() need to acquire ni->size_lock
unconditionally on every copied folio?

ntfs_file_buffered_write() routes all non-resident buffered writes through
ntfs_iomap_copy_ops, including steady-state overwrites of already-mapped
extents where ntfs_set_uncopied() was never called.  Because ntfs uses
order-0 folios, this takes an IRQ-disabling write lock on ni->size_lock for
every 4 KiB folio, dirtying the first cacheline of struct ntfs_inode and
contending with concurrent size_lock readers.

Since the inode lock serializes all writers of uncopied_start and
uncopied_end, checking ni->uncopied_start < ni->uncopied_end before taking
ni->size_lock would avoid the lock on already-mapped overwrites.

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
Once writeback allocates an already-copied prefix of a delalloc mapping,
does ntfs_iomap_valid() permanently lose its validity_cookie fast path for
the rest of the write?

ntfs_attr_map_cluster() increments ni->alloc_seq on every writeback
allocation, even when it only allocates clusters before ni->uncopied_start.
Because iomap is const here and no validated sequence is cached on ni, the
validity_cookie check fails on every remaining 4 KiB folio of the mapping.

Each remaining folio then takes ni->size_lock and ni->runlist.lock and walks
the runlist, stalling the writer whenever concurrent writeback holds
ni->runlist.lock for writing.

[ ... ]

> +static loff_t ntfs_dirty_range_end(struct ntfs_writeback_ctx *ctx,
> +				   struct folio *folio, loff_t end)
> +{
> +	struct address_space *mapping =3D ctx->wpc.inode->i_mapping;
> +	pgoff_t index =3D folio_next_index(folio);
> +	pgoff_t last =3D min_t(u64, DIV_ROUND_UP(end, PAGE_SIZE), ULONG_MAX);
> +
> +	/*
> +	 * When the allocation of an earlier mapping came up short, writeback
> +	 * comes back here for a folio inside the range that was found dirty
> +	 * then.  Look only past that range, or a file written into fragmented
> +	 * free space is scanned once per extent.  A folio of the range that
> +	 * is clean by now was written back or truncated, and a buffered write
> +	 * that dirties it again is held off by ntfs_uncopied_limit().
> +	 */
> +	if (folio->index >=3D ctx->dirty_index && index < ctx->dirty_end)
> +		index =3D ctx->dirty_end;
> +	while (index < last &&
> +	       xa_get_mark(&mapping->i_pages, index, PAGECACHE_TAG_DIRTY))
> +		index++;
> +	ctx->dirty_index =3D folio->index;
> +	ctx->dirty_end =3D index;
> +	return min_t(loff_t, (loff_t)index << PAGE_SHIFT, end);
> +}

[Severity: High]
Can fast-forwarding index to a stale ctx->dirty_end skip checking absent
folios inside a multi-page cluster and cause writeback to allocate that
cluster without zeroing it?

Consider a volume with 64 KiB clusters and 4 KiB pages where clusters 0..2
are dirty below initialized_size:

CPU0 (writeback)                      CPU1 (hole punch + pwrite)
ntfs_dirty_range_end(folio 0)
  ctx->dirty_end =3D 48
short alloc for cluster 0
                                      fallocate(PUNCH_HOLE, 64K, 128K)
                                      pwrite(64K, 68K)
                                        uncopied =3D [64K, 132K)
                                        ntfs_zero_range(128K, 64K)
                                          dirties & unlocks folio 32
ntfs_writeback_range(folio 32)
  ntfs_uncopied_limit() -> no clamp
  ntfs_dirty_range_end()
    index =3D ctx->dirty_end (48)  <-- skips absent folios 33..47
  ntfs_writeback_cluster_end()
    *zero =3D false
  ntfs_attr_map_cluster(..., false)  <-- allocates cluster 2 unzeroed
                                          -ENOMEM on folio 33
                                        truncate_pagecache_range()
                                        ntfs_attr_punch_delalloc()
                                          skips allocated cluster 2

In ntfs_uncopied_limit(), offset (128K) is at cstart + cs (128K) and
dirty_end is 0, so it neither clamps end nor sets *zero.  Because
ntfs_dirty_range_end() trusts ctx->dirty_end, ntfs_writeback_cluster_end()
sees end =3D=3D 192K and leaves *zero false.  When ntfs_zero_range() fails =
with
-ENOMEM, the error path drops folio 32 and cannot punch the now-allocated
cluster 2, permanently exposing up to 64 KiB of stale disk data to readers.

The same unzeroed allocation can happen during first-cluster zeroing when
uncopied_start =3D=3D cstart, or after a short write whose
ntfs_dirty_cluster_tail() fails with -ENOMEM and clears uncopied.

[ ... ]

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
Can the unlocked 64-bit read of ni->initialized_size here race with
concurrent updates and tear on 32-bit kernels?

ntfs_writeback_cluster_end() reads ni->initialized_size without holding
ni->size_lock, mrec_lock, runlist.lock, or inode_lock.  Meanwhile,
ntfs_attr_set_initialized_size() and ntfs_non_resident_attr_shrink() in
fs/ntfs/attrib.c update ni->initialized_size without taking ni->size_lock,
which also leaves the read under size_lock in ntfs_uncopied_limit()
unsynchronized against them.

On 32-bit architectures, a concurrent update crossing a 4 GiB boundary can
tear to a smaller value such as 0, causing ntfs_writeback_cluster_end() or
ntfs_uncopied_limit() to skip on-disk zeroing of a partially dirty cluster
and expose stale disk data.

[ ... ]

>  static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
>  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
>  	if (offset < wpc->iomap.offset ||
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length) {
> +		struct ntfs_writeback_ctx *ctx =3D
> +			container_of(wpc, struct ntfs_writeback_ctx, wpc);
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
> +			end =3D ntfs_dirty_range_end(ctx, folio, end);
> +			end =3D ntfs_writeback_cluster_end(inode, folio, offset,
> +							 end, &zero);
> +		}
> +		if (zero || zero_partial)
> +			ntfs_iomap_flags |=3D NTFS_IOMAP_FLAGS_ZERO_NEW;
> +		error =3D __ntfs_write_iomap_begin(inode, offset, end - offset,
> +						 IOMAP_WRITE, &wpc->iomap,
> +						 ntfs_iomap_flags);
>  		if (error)
>  			return error;
>  	}

[Severity: Medium]
Can the window between scanning dirty folios here and acquiring
ni->runlist.lock in ntfs_write_da_iomap_begin_non_resident() allow writeback
to allocate an unzeroed partially dirty cluster?

With 64 KiB clusters and 4 KiB pages, suppose clusters 0 and 1 form one
dirty delalloc run below initialized_size:

CPU0 (writeback, folio 0 locked)      CPU1 (hole punch + short pwrite)
ntfs_writeback_range(offset=3D0)
  scans clusters 0..1 (all dirty)
  end =3D 128K, zero =3D false
                                      fallocate(PUNCH_HOLE, 64K, 64K)
                                      pwrite(64K, 64K) -> short 4K copy
                                        ntfs_dirty_cluster_tail()
                                          -ENOMEM (folios 17..31 absent)
                                        cluster 1 stays LCN_DELALLOC
                                        ntfs_set_uncopied(ni, 0, 0)
__ntfs_write_iomap_begin(0, 128K)
  down_write(&ni->runlist.lock)
  ntfs_uncopied_limit() -> 128K
  ntfs_attr_map_cluster(..., false)  <-- allocates cluster 1 unzeroed

ntfs_write_da_iomap_begin_non_resident() re-checks ntfs_uncopied_limit()
under ni->runlist.lock, but does not re-verify dirty-folio coverage.  Once
the short write clears uncopied after ntfs_dirty_cluster_tail() fails, CPU0
allocates cluster 1 on disk without zeroing it, permanently exposing 60 KiB
of stale disk data to readers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D14
