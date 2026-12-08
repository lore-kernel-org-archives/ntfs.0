Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709108;
	b=3dP2nOYXTv7t8S/HnUcSFREZiJQkZpE4DWpSiH3SEPxu4DhtjBw9y4RdLQhcGeQNKGAI
	 WU+p7Jqroj1+s3zHaBgmAgR+5mlJpkVeLO0f4PWikOdBWLRSv7LKxcm2O+WBMV0TAsjUB
	 Vkqz6nEU1GsGStRVOoYIyqoESEhti6NJFTdf04TmAfobMv5+oBISV6l/x1tlialln15Pa
	 goHOWJa7Z9Z37Q/QOuyQ62yKQvQmDV9CrRQnKeSw3cTxWHMb9wgHFBRAaQgxpT0pAHSYm
	 y+E+roPMDBpGhpFGxQ05iNwbX7UmkRMIa2OqY2kljtiwf6fJ1lXQInhkN2vsPXTXaUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YRSdJ8idrwQBbwP18yl7x820ENHrQozytQShBpmmFUY=;
	b=pMegMC5Zhalx17JmQDmQQhoex0WMe2VvtXR3Y3AOxmsATE25GUh+HPDlXD6TlHOenVzB
	 xXSC9HM4mb7CAFHwNz7WNbJkjSBWCMHlllHvp1SSsDyiEaQdRelW7/9aA5Sg66v7kz0rg
	 PsB7hKVq9/RqsguBC5X6v1DP9WZWqT9Ue9Cm1Bl0W7PzcrvwhjQy3JZY4i7NWd7BNef2Z
	 V4WLyGSblJZtqx7uz4lcGWJ2plJz0srY9r3J/YSjCke5ObQBVHbl3zVLtVceFpRk29NkN
	 pPcu8nMQnbW4SxCXHJmmUzbGkAuO0Hyl6ybmFlZbAVHRsjym+1/anPmFFtz7eyYyFJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI4UJOSl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC05606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 05:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI4UJOSl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789441F0092B;
	Tue,  8 Dec 2026 05:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709108;
	bh=YRSdJ8idrwQBbwP18yl7x820ENHrQozytQShBpmmFUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SI4UJOSlc5kGog6c2hJq+Dn2SmWmNdfXuo29qU7vS2bcJuQkXwatSV2GjyOb+7/Vz
	 K2nTuFZOm8NFd6vCP3LHYnktRSWKvuy8Go7ub8HE1QQ6UKAWcHbemAumu/KfvumIHC
	 BwTumUp/NUIsisrBo7Ef/5UdSI+sRIW2dzA4MMNTvT6NGuXj2TOsDX3h7a+2dm4hNN
	 P/HwBaL1qvlcnyLcyUdR/sq/dsEb6xf9UJqgYdw/AZa2KHArirkphjt2JpK0uPOvsA
	 Wv32ncA9gGHEVDdtlQIAa4/qSn+4+wqzacCXnUzMykkwCF6oTasUqD2TSLtTjaySRJ
	 jnxQgVYPas31g==
Message-ID: <sashiko-outbox-255831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 14/16] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-14-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-14-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 05:51:48 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Critical] ntfs: ntfs_zero_range() advances uncopied_start and breaks
  ntfs_iomap_valid()
- [Critical] ntfs: ntfs_zero_range() empties uncopied range mid-cluster
  on large clusters
- [Critical] ntfs: unlocked initialized_size TOCTOU in
  ntfs_writeback_cluster_end()
- [Critical] ntfs: ntfs_write_iomap_end() clears uncopied range before
  write rollback
- [Critical] ntfs: writeback ignores sub-folio dirty state in
  ntfs_uncopied_limit()
- [Medium] ntfs: unconditional per-folio size_lock in put_folio on
  mapped writes
- [Medium] ntfs: repeated per-page xa_get_mark() rescans in delalloc
  writeback
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
- [Low] ntfs: 32-bit pgoff_t truncation in ntfs_dirty_range_end() near
  16 TiB
--

commit 13874789da867e06a902b6881db616a4ff1fd410
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit tracks the uncopied byte range of an in-progress buffered
write in ntfs_inode and limits writeback delalloc mappings to contiguous
dirty folios outside that range, zeroing partially dirty clusters larger
than a page before mapping them.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 5d1ece5b50a57..949a1dc684906 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -15,12 +16,73 @@
> +static loff_t ntfs_uncopied_limit(struct ntfs_inode *ni, loff_t offset,
> +				  loff_t dirty_end, loff_t end, bool *zero)
> +{
> +	u32 cs =3D ni->vol->cluster_size;
> +	unsigned long flags;
> +	loff_t cstart;
> +
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	if (ni->uncopied_start >=3D ni->uncopied_end ||
> +	    offset >=3D ni->uncopied_end)
> +		goto out;
> +	cstart =3D round_down(ni->uncopied_start, cs);
> +	if (offset < cstart) {
> +		end =3D min(end, cstart);
> +		goto out;
> +	}
> +	if (dirty_end)
> +		end =3D min(end, dirty_end);
> +	if (ni->uncopied_start !=3D cstart && offset < cstart + cs) {
> +		end =3D min(end, cstart + cs);
> +		if (cs > i_blocksize(VFS_I(ni)) &&
> +		    cstart < ni->initialized_size)
> +			*zero =3D true;
> +	}
> +out:
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	return end;
> +}

[Severity: Critical]
As reported by liubaolin on v5 [1], can writeback still allocate a
partially dirty delalloc cluster without zeroing it when
sector_size < cluster_size (such as 512-byte sectors with 4 KiB
clusters)?

Suppose a first sub-cluster write of 4608 bytes at offset 0 leaves
cluster 1 in LCN_DELALLOC with only sector 0 dirty in folio 1, while
PAGECACHE_TAG_DIRTY is set on folio 1.  A second extending write of
4096 bytes at offset 4096 raises ni->initialized_size to 8192 in
ntfs_extend_initialized_size() before copying, sees cluster 1 is already
LCN_DELALLOC (skipping ntfs_zero_range()), and sets the uncopied range
to [4096, 8192).

If writeback runs on folio 1 before ntfs_set_uncopied(), the uncopied
range is empty; once it is set, ni->uncopied_start =3D=3D cstart (4096), so
the ni->uncopied_start !=3D cstart check is false and *zero stays false.
ntfs_writeback_cluster_end() also returns early with *zero =3D false for
cs <=3D PAGE_SIZE (and for cs > PAGE_SIZE only checks folio-level
PAGECACHE_TAG_DIRTY rather than per-sector state in iomap_folio_state).

ntfs_attr_map_cluster() then allocates cluster 1 with zero_new =3D false
while writeback writes only [4096, 4608), so lockless readers (mmap page
faults or splice()) on [4608, 8192) map cluster 1 below
ni->initialized_size and read stale deleted-file data from disk.

> @@ -61,6 +123,14 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  				    offset2,
>  				    folio_size(folio));
>  	}
> +	/* [pos, pos + len) is copied, or zeroed, and dirty */
> +	if (len) {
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
Does this unconditionally take write_lock_irqsave(&ni->size_lock, flags)
on every 4 KiB folio even when no delalloc uncopied range is active?

On buffered overwrites of already-allocated (IOMAP_MAPPED) files and on
non-delalloc iomap_zero_range() calls, uncopied_start =3D=3D uncopied_end =
=3D=3D
0.  Because ni->size_lock shares the first cacheline of struct
ntfs_inode with hot read-mostly fields (ni->state, ni->mft_no, ni->vol),
taking the exclusive lock per folio causes cacheline bouncing and
serializes concurrent size_lock readers.  Checking an unlocked indicator
updated under size_lock when an uncopied range is active would keep
mapped writes off this lock.

> @@ -109,9 +181,21 @@ static bool ntfs_iomap_valid(struct inode *inode, co=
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
Once writeback allocates an earlier cluster and bumps ni->alloc_seq,
does returning true here permanently disable the validity_cookie fast
path for the rest of the buffered write?

iomap_write_begin() calls ntfs_iomap_valid() on every 4 KiB folio with a
const struct iomap *, so iomap->validity_cookie stays unequal to
ntfs_alloc_cookie(ni).  Every remaining folio then takes size_lock and
down_read(&ni->runlist.lock) to walk the runlist, blocking the writer
behind writeback holding runlist.lock for writing.  Recording the last
validated alloc_seq in ntfs_inode (serialized by the inode lock) would
restore the fast path after the first revalidation.

> @@ -521,17 +605,19 @@ static int ntfs_write_simple_iomap_begin_non_reside=
nt(struct inode *inode, loff_
>  		rl_length =3D ntfs_cluster_to_bytes(vol, max_clu_count);
>  		if (length > rl_length - vcn_ofs)
>  			iomap->length =3D rl_length - vcn_ofs;
>  		else
>  			iomap->length =3D length;
> +		/* before writeback can see the new delalloc clusters */
> +		ntfs_set_uncopied(ni, offset, offset + iomap->length);
> +		up_write(&ni->runlist.lock);
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +
> +		if (lcn < LCN_DELALLOC)
> +			ntfs_hold_dirty_clusters(vol, max_clu_count);

[Severity: Critical]
Can calling ntfs_set_uncopied() before ntfs_zero_range() advance
ni->uncopied_start past the leading cluster and break ntfs_iomap_valid()?

For an unaligned write into a multi-cluster hole (vcn_ofs !=3D 0),
ntfs_zero_range() calls iomap_zero_range() with &ntfs_iomap_folio_ops,
which invokes ntfs_iomap_put_folio_non_resident() and advances
ni->uncopied_start to the end of cluster vcn before iomap_write_iter()
has copied anything at offset:

CPU0 (buffered write)             CPU1 (mmap write + reclaim)
ntfs_write_simple_iomap_begin...
  ntfs_set_uncopied(offset, end)
  ntfs_zero_range(cstart, cs)
    ntfs_iomap_put_folio_non_res...
      uncopied_start =3D cstart + cs
  /* stalls before folio lock */
                                  ntfs_filemap_page_mkwrite()
                                    allocates cluster vcn
                                    bumps ni->alloc_seq
                                    writes [block_start, offset)
                                  writeback + folio eviction
iomap_write_begin(offset)
  ntfs_iomap_valid()
    start =3D uncopied_start        <-- skips cluster vcn
    returns true
  folio_zero_segments(...)        <-- zeroes CPU1's committed data

Because clusters [vcn + 1, end) are still LCN_DELALLOC, ntfs_iomap_valid()
erroneously returns true.  __iomap_write_begin() then sees IOMAP_DELALLOC
and zeroes [block_start, offset) instead of reading the sector from disk,
silently overwriting the concurrent MAP_SHARED write.

[ ... ]

> @@ -626,9 +715,22 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  	down_write(&ni->runlist.lock);
> +	/*
> +	 * ntfs_writeback_range() checked the uncopied range under an earlier
> +	 * hold of this lock.  A write may have started since and made clusters
> +	 * of this run delalloc again, after a truncate or a hole punch.  Check
> +	 * it again now.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK) {
> +		length =3D ntfs_uncopied_limit(ni, offset, 0, offset + length,
> +					     &zero_new) - offset;
> +		max_clu_count =3D ntfs_bytes_to_cluster(vol, length +
> +						      vol->cluster_size - 1);
> +	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,

[Severity: Critical]
Is re-checking only ntfs_uncopied_limit() under runlist.lock sufficient
when cluster_size > PAGE_SIZE?

In ntfs_write_simple_iomap_begin_non_resident(), ntfs_set_uncopied()
records unrounded offset + iomap->length instead of the cluster end.
When a 4 KiB write on a 64 KiB cluster volume calls ntfs_zero_range() to
zero the whole cluster, zeroing just the first folio advances
ni->uncopied_start to ni->uncopied_end and clears the guard while the
remaining 15 folios are still unzeroed:

CPU0 (writeback on folio 0)       CPU1 (punch hole + 4 KiB write)
ntfs_writeback_range()
  end =3D 128 KiB, zero =3D false
  /* pauses before runlist.lock */
                                  fallocate(PUNCH_HOLE, 64 KiB, 64 KiB)
                                    evicts folios 16..31, cluster 1 hole
                                  pwrite(64 KiB, 4 KiB)
                                    cluster 1 -> LCN_DELALLOC
                                    ntfs_set_uncopied(64 KiB, 68 KiB)
                                    ntfs_zero_range(64 KiB, 64 KiB)
                                      zeroes folio 16 -> uncopied empty
                                      /* folios 17..31 still unzeroed */
ntfs_write_da_iomap_begin...
  down_write(&ni->runlist.lock)
  ntfs_uncopied_limit()           <-- sees empty range, zero_new =3D false
  ntfs_attr_map_cluster()         <-- allocates cluster 1 unzeroed

Without re-verifying dirty folio coverage under runlist.lock,
ntfs_attr_map_cluster() allocates cluster 1 unzeroed and exposes up to
60 KiB of stale deleted-file data in [68 KiB, 128 KiB) to readers.  This
becomes permanent if ntfs_zero_range() fails on folio 17 (for example
with -EINTR or -ENOMEM), because __ntfs_write_delalloc_release() leaves
cluster 1 in LCN_DELALLOC while folio 16 is dirty.

> @@ -962,6 +1064,9 @@ static int ntfs_write_iomap_end(struct inode *inode,=
 loff_t pos, loff_t length,
>  	    !(flags & IOMAP_FAULT) && written < length)
>  		ntfs_write_delalloc_release(inode, pos, length, written, flags,
>  					    iomap);
> +	/* only a buffered write maps delalloc; what it did not copy is gone */
> +	if (iomap->type =3D=3D IOMAP_DELALLOC)
> +		ntfs_set_uncopied(NTFS_I(inode), 0, 0);
>  	return written;
>  }

[Severity: Critical]
Does clearing the uncopied range here race with ntfs_write_rollback()
after a short extending write on an existing LCN_DELALLOC cluster?

Suppose a 64 KiB cluster volume has i_size =3D=3D initialized_size =3D=3D 4=
 KiB,
cluster 0 in LCN_DELALLOC, and folio 0 dirty:

CPU0 (writeback on folio 0)       CPU1 (pwrite 60 KiB at 4 KiB)
ntfs_writeback_range()
  reads initialized_size (4 KiB)
  zero =3D false
  /* pauses before mrec_lock */
                                  ntfs_extend_initialized_size(64 KiB)
                                  ntfs_set_uncopied(4 KiB, 64 KiB)
                                  copies folio 1, hits -EFAULT at 8 KiB
                                  ntfs_write_iomap_end()
                                    /* WAS_HOLE clear: skips tail zero */
                                    ntfs_set_uncopied(0, 0)
ntfs_write_da_iomap_begin...
  ntfs_uncopied_limit()           <-- sees empty range, zero_new =3D false
  ntfs_attr_map_cluster()         <-- allocates cluster 0 unzeroed
                                  ntfs_write_rollback()

Between ntfs_set_uncopied(0, 0) and ntfs_write_rollback() in
ntfs_file_write_iter(), writeback allocates cluster 0 unzeroed while
ni->initialized_size is still 64 KiB, allowing lockless readers on
[8 KiB, 64 KiB) to read stale deleted-file data from disk.

[ ... ]

> @@ -990,17 +1095,137 @@ static int ntfs_dio_iomap_begin(struct inode *ino=
de, loff_t offset,
> +static loff_t ntfs_dirty_range_end(struct address_space *mapping,
> +				   struct folio *folio, loff_t end)
> +{
> +	pgoff_t index =3D folio_next_index(folio);
> +	pgoff_t last =3D DIV_ROUND_UP(end, PAGE_SIZE);
> +
> +	while (index < last &&
> +	       xa_get_mark(&mapping->i_pages, index, PAGECACHE_TAG_DIRTY))
> +		index++;
> +	return min_t(loff_t, (loff_t)index << PAGE_SHIFT, end);
> +}

[Severity: Low]
Can DIV_ROUND_UP(end, PAGE_SIZE) truncate when assigned to 32-bit pgoff_t
on 32-bit kernels?

With sb->s_maxbytes set to MAX_LFS_FILESIZE (16 TiB - 4 KiB), cluster
rounding or default 64 KiB preallocation in ntfs_expand_for_write() can
push ni->allocated_size to >=3D 0x100000000000LL.  During writeback in the
final 16 MiB, last wraps below index and terminates the scan after one
folio, causing ntfs_writeback_cluster_end() on cluster_size > PAGE_SIZE
volumes to treat every dirty cluster there as partly dirty and force
single-cluster allocations with unnecessary disk zeroing.  Clamping the
page count to ULONG_MAX avoids the truncation.

[Severity: Medium]
Can this loop cause heavy XArray rescan overhead on fragmented volumes?

Each iteration calls xa_get_mark(), which enters rcu_read_lock() and
walks from the XArray root to the leaf (the backward loop in
ntfs_writeback_cluster_end() does the same).  In addition,
ntfs_attr_map_cluster() calls ntfs_cluster_alloc() with is_contig =3D true,
so on a fragmented volume each short contiguous extent leaves the tail in
LCN_DELALLOC and re-scans the same next 16 MiB (up to 4,096 pages) from
scratch.  Walking the range with a single XA_STATE cursor under one
rcu_read_lock() and caching the scanned dirty boundary in the writeback
context would avoid both overheads.

> +static loff_t ntfs_writeback_cluster_end(struct inode *inode,
> +					 struct folio *folio, loff_t offset,
> +					 loff_t end, bool *zero)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	u32 cs =3D ni->vol->cluster_size;
> +	loff_t cstart =3D round_down(offset, cs);
> +	loff_t cend =3D cstart + cs;
> +	loff_t init =3D round_up(ni->initialized_size, PAGE_SIZE);
> +	pgoff_t index;
> +
> +	*zero =3D false;
> +	if (cs <=3D PAGE_SIZE)
> +		return end;
> +	if (end < min(cend, init))
> +		*zero =3D true;
> +	for (index =3D cstart >> PAGE_SHIFT; !*zero && index < folio->index &&
> +	     ((loff_t)index << PAGE_SHIFT) < init; index++)
> +		if (!xa_get_mark(&inode->i_mapping->i_pages, index,
> +				 PAGECACHE_TAG_DIRTY))
> +			*zero =3D true;
> +	if (*zero || end < cend)
> +		return min(end, cend);
> +	return round_down(end, cs);
> +}

[Severity: Critical]
Is reading s64 ni->initialized_size here without mrec_lock, size_lock,
or runlist.lock safe against a concurrent extending write (and a torn
64-bit load on 32-bit platforms)?

ntfs_attr_set_initialized_size() updates ni->initialized_size under
mrec_lock, and ntfs_write_da_iomap_begin_non_resident() never re-checks
ni->initialized_size after taking mrec_lock and runlist.lock.  On a
64 KiB cluster volume with initialized_size =3D=3D 4 KiB, cluster 0 in
LCN_DELALLOC, and folio 0 dirty:

CPU0 (writeback on folio 0)       CPU1 (pwrite 65536 at 0)
ntfs_writeback_cluster_end()
  reads initialized_size (4 KiB)
  sets *zero =3D false
  /* pauses before mrec_lock */
                                  ntfs_extend_initialized_size(64 KiB)
                                    ni->initialized_size =3D 64 KiB
                                  ntfs_set_uncopied(0, 64 KiB)
                                  blocks on folio_lock(folio 0)
ntfs_write_da_iomap_begin...
  down_write(&ni->runlist.lock)
  ntfs_uncopied_limit()           <-- uncopied_start =3D=3D cstart: zero fa=
lse
  ntfs_attr_map_cluster()         <-- allocates cluster 0 unzeroed

Writeback allocates all 64 KiB of cluster 0 without zeroing it while
only writing folio 0, so lockless readers (mmap page faults or
splice()) on [4 KiB, 64 KiB) see offset < ni->initialized_size and read
60 KiB of stale deleted-file data from disk.

[1] https://lore.kernel.org/r/ff489dfe-9fae-4b52-aa8f-646ab5c27698@163.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D14
