Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994392;
	b=0iRPanLeHucbKx4GmbYjLvIreheiC9WkPVsVzTo1Q7IIrAIVsz1tu6pYKDLZw/1TNHuu
	 bpaiWvDglFXRK52QfGBz6/FGJ8+CxyFzZKv0LXlU4lExn+idh5oxWhKWob0WAAs4qxjAm
	 pOsGTGFrxomj6bwATqgG6PmRdavjr0HzSkZCItq882B1g8wQ4r1Cf0Xjne7ziVCKM/U2Q
	 xQY2FlqiDuDa51aCKL7ycaZcZmNSMwXHNGAQjhetErkxt/1F9pKnTYtiDpDUd+hMxwBwj
	 QCidbXTiPb5ICWuvu3kPLU8gCWT2CCn9BCe4G4LA0JKluTYc+O1ZZkn21fULKe83+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B9y71mxH36kXHCDxv9jniRPKpAqqcZU3bJrPaO9s7pw=;
	b=KiJaC0h2HkGCuYJ4+/+SUyxNqqBR/xVZa4ZIvBBRhtXRUdFLcrD9+Ff0Te2qDFQDk75e
	 wb2O22Gj37rz0P11Q8ngX8AWLoenF0HcXAcswY6SnSjQiyaetB/P5PM3b4shPfCjCco5x
	 C1dt948bmHH1Ic+cKM/nRfiGNMFhMioZsCyYUntYzMimm+qw2ngRTKC931Vvp8gzitS7F
	 f4WwpDX215GLW0Ah2hJqdbfhtgvBLn/8KXilO3evbCf9FWlaBaDvqLyR0Fmp/DIbz9SQk
	 Ojy9RWRKgoXUDPDR/DPP+WDmY6ZD4iR56awX+y0ud0V5JfBBFhw6S3CZSeAxiB8q9Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UegEMA4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DFA606A330
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 13:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UegEMA4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3D01F00A06;
	Fri, 11 Dec 2026 13:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994392;
	bh=B9y71mxH36kXHCDxv9jniRPKpAqqcZU3bJrPaO9s7pw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UegEMA4e3Imi7fLhmaZxd7UeqPpBQSrzdgdhTKjr/jjbBMyU/vuM1z1FLO+XA9YrW
	 UeafCbBgvNiaA7xXZnvJvHL8mBZOnow1H8qRrbKAU+Izp8Nkrhw0KC94lthhLzSrZZ
	 8NKmxVUHbN3Sr/u8Hj9Z4Zci/3zmKtKw9ULZsl4BbpTrLsFZ0Bl09vft00W1eV7clc
	 4zROMr353N5H+7oM1IDEB2eZS9llEY8lSSIK6X7C2EEv8uK9tUOe3v0kcrlYVPa/3a
	 1ki6peBiSh4cRfIeFwWhGVJFUThFhOsEBQcU67Qi3kwgYx1htM8LG+DBKd87QRMH2k
	 hnrvleHLpdA9g==
Message-ID: <sashiko-outbox-263465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/18] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-14-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-14-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 13:06:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] ntfs: stale ctx->dirty_end skips zeroing large delalloc
  clusters
- [Critical] ntfs: TOCTOU in writeback scan allocates unzeroed delalloc
  cluster
- [Medium] ntfs: unsynchronized 64-bit ni->initialized_size reads can
  tear
- [Medium] ntfs: unconditional per-folio size_lock in put_folio() on
  writes
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
- [Medium] ntfs: unlocked 64-bit initialized_size read in
  ntfs_writeback_cluster_end()
--

commit 61158a92608d9a2d6bd6ea70c18d634ee86da727
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit limits writeback mappings of delayed-allocation runs to
contiguous dirty folios and tracks the uncopied byte range of an in-flight
buffered write so writeback does not allocate uncopied clusters or expose
stale disk contents.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 33e98eca44ac6..d2351b0ab9f44 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -15,12 +16,74 @@

[ ... ]

> +static loff_t ntfs_uncopied_limit(struct ntfs_inode *ni, loff_t offset,
> +				  loff_t dirty_end, loff_t end, bool *zero)
> +{

[ ... ]

> +	if (ni->uncopied_start !=3D cstart && offset < cstart + cs) {
> +		end =3D min(end, cstart + cs);
> +		if (cs > i_blocksize(VFS_I(ni)) &&
> +		    cstart < ni->initialized_size)
> +			*zero =3D true;
> +	}

[Severity: Medium]
Can the read of ni->initialized_size here race and tear against concurrent
updates?

ntfs_writeback_run_end() calls ntfs_uncopied_limit() without mrec_lock, and
ntfs_attr_set_initialized_size() and ntfs_non_resident_attr_shrink() write
ni->initialized_size without holding ni->size_lock.

On 32-bit kernels, a 64-bit update across a 4 GiB boundary can tear to a
smaller value such as 0.  That makes cstart < ni->initialized_size false and
skips on-disk zeroing of a partially dirty cluster, leaving stale data on
disk.

Taking ni->size_lock in ntfs_attr_set_initialized_size() and
ntfs_non_resident_attr_shrink(), as other paths in fs/ntfs already do, would
serialize these accesses.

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

[Severity: Medium]
Does this need to acquire write_lock_irqsave(&ni->size_lock, flags) on every
folio of a mapped overwrite?

ntfs_file_buffered_write() uses ntfs_iomap_copy_ops for all non-resident
writes, so this takes an exclusive IRQ-disabling lock on every 4 KiB folio
even when overwriting IOMAP_MAPPED extents where uncopied_start =3D=3D
uncopied_end =3D=3D 0.

Because size_lock sits at offset 0 of struct ntfs_inode alongside hot
read-mostly fields such as state, flags, count, and vol, this dirties that
cacheline on every folio and contends with concurrent size_lock readers.

Since the buffered writer holds inode_lock and is the only updater of
uncopied_start and uncopied_end, checking ni->uncopied_start <
ni->uncopied_end before taking size_lock would avoid the lock on overwrites.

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
Does returning true here permanently defeat the validity_cookie fast path
for the rest of the delalloc mapping?

When background writeback allocates already-copied prefix clusters of a
large write into a hole, ntfs_attr_map_cluster() increments ni->alloc_seq.
Because iomap is const and no validated sequence is cached, every remaining
4 KiB folio of that mapping misses the cookie check.

Each remaining folio then takes ni->size_lock and ni->runlist.lock and walks
the runlist, stalling the writer whenever writeback holds runlist.lock for
writing.

Caching the last validated alloc_seq in ntfs_inode under inode_lock, or
skipping the alloc_seq bump when writeback only allocates clusters before
round_down(uncopied_start, cluster_size), would keep the lockless path.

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

[Severity: Critical]
Can the cached ctx->dirty_end skip scanning missing folios and allocate a
multi-page delalloc cluster without zeroing it on disk?

With 64 KiB clusters and a 192 KiB file (clusters 0..2, folios 0..47) all
dirty in one LCN_DELALLOC run, a short allocation on cluster 0 leaves
ctx->dirty_end =3D 48:

CPU0 (writeback)                  CPU1 (punch + buffered write)
ntfs_writeback_range(folio 0)
  ntfs_dirty_range_end()
    ctx->dirty_end =3D 48
  maps cluster 0 (short alloc)
                                  fallocate(PUNCH_HOLE, 64K, 128K)
                                    evicts folios 16..47
                                  pwrite(64K, 68K)
                                    marks clusters 1..2 LCN_DELALLOC
                                    uncopied =3D [64K, 132K)
                                    up_write(&ni->runlist.lock)
                                    ntfs_zero_range(128K, 64K)
                                      dirties & unlocks folio 32
ntfs_writeback_range(folio 32)
  ntfs_uncopied_limit()
    offset >=3D cstart + cs -> no-op
  ntfs_dirty_range_end()
    index =3D ctx->dirty_end (48)   <-- skips missing folios 33..47
  ntfs_writeback_cluster_end()
    *zero =3D false
  ntfs_attr_map_cluster(zero=3D0)   <-- allocates unzeroed cluster 2

Because ntfs_zero_range() does not advance uncopied_start, cstart stays at
64 KiB and ntfs_uncopied_limit() is a no-op for cluster 2.  Fast-forwarding
to ctx->dirty_end hides missing folios 33..47, publishing cluster 2 unzeroed
and leaking up to 60 KiB of stale disk data to readers.

Separately, both ntfs_dirty_range_end() and ntfs_writeback_cluster_end()
walk from the xarray root on every page via xa_get_mark() instead of using a
single XA_STATE traversal.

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
> +	pgoff_t index;
> +
> +	*zero =3D false;
> +	if (cs <=3D PAGE_SIZE)
> +		return end;
> +	if (end < min(cend, init))
> +		*zero =3D true;

[Severity: Medium]
Can this unlocked read of 64-bit ni->initialized_size tear on 32-bit kernels
and skip zeroing a partially dirty cluster?

ntfs_writeback_cluster_end() reads ni->initialized_size without holding
ni->size_lock, mrec_lock, or runlist.lock while concurrent writers in
ntfs_attr_set_initialized_size() and ntfs_non_resident_attr_shrink() update
it.

If the 64-bit load tears to 0 while crossing a 4 GiB boundary, init becomes
0, so both end < min(cend, init) and the preceding-folio loop skip setting
*zero =3D true, exposing stale disk data in the clean pages of the cluster.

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

[Severity: Critical]
Is there a TOCTOU race between scanning dirty folios here and allocating
clusters under runlist.lock in ntfs_write_da_iomap_begin_non_resident()?

Even without ctx->dirty_end caching, dirty-folio coverage and the zero flag
are computed outside runlist.lock, while the locked path only re-checks
ntfs_uncopied_limit().  With 64 KiB clusters and a 128 KiB file (clusters
0..1 in one LCN_DELALLOC run, all folios dirty):

CPU0 (writeback)                  CPU1 (punch + killed write)
ntfs_writeback_range(folio 0)
  scans dirty folios 0..31
  end =3D 128K, zero =3D false
                                  fallocate(PUNCH_HOLE, 64K, 64K)
                                    evicts folios 16..31
                                  pwrite(64K, 4K)
                                    marks cluster 1 LCN_DELALLOC
                                    ntfs_zero_range(64K, 64K)
                                      dirties folio 16
                                      folio 17 -> -EINTR (SIGKILL)
                                    __ntfs_write_delalloc_release()
                                      leaves cluster 1 LCN_DELALLOC
                                    ntfs_set_uncopied(ni, 0, 0)
__ntfs_write_iomap_begin(0, 128K)
  down_write(&ni->runlist.lock)
  ntfs_uncopied_limit() -> no-op
  ntfs_attr_map_cluster(zero=3D0)   <-- allocates unzeroed cluster 1

Because folio 16 is dirty, ntfs_write_delalloc_punch() rounds the clean tail
up to 128 KiB and keeps cluster 1 as LCN_DELALLOC with folios 17..31 absent.
Once uncopied is cleared, CPU0 allocates cluster 1 unzeroed, permanently
exposing 60 KiB of stale deleted-file data in [68 KiB, 128 KiB).

Re-validating dirty-folio coverage under runlist.lock (or using an
unkillable zeroing helper that leaves no partly-dirty delalloc cluster on
error) would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D14
