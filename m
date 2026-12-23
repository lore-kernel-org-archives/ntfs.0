Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020861;
	b=GjbOphzacMV+O63/qf+5lf8/93WMDgX6pOzzJW+JIy9aJdhj6Tjv3yjAv6fV50w3Fm2X
	 /sfhrv7hq4NGT99kJIPOTMz4cBO28ABM7ry6Ale62bbOCAWPmApAysqIG3zu6FXVhf5eu
	 HWkP9+g9EP/U6b49C5pCSXnBL1v5QuwmWkLddz2ER3GQwt2VOPs2Rv4wqo6r2EMph3FJs
	 vs77ARrL/jQNhk1HnDjEf5gmeK4chQgEr+0pRZ42qMjFHGBCyrPxzrvFx6dw7yVY8CFRD
	 n8aCDNQ/zlHCubmJjjSnAKa9dauGRKE1FwURPECWboedgZlF6lwh4GTC1XzKlDHxrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020861;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HH8LWfSB+2dZHeRsoS2T+HIK+6r2JVWpg4ZiHOoyFuc=;
	b=Ukp83+KW8s4wE3ihwNsBJ+rvXi17cFo1hWHF7LRNubnzGJEDQHtHLlmtPOJaTh46ctTz
	 XUwkpgrnHARx+glqC7BIGEAVx/d5dYQCaT68+LOtmbUvm2I6b6VsfUfUDHfz9Tfo6HokX
	 vBodPxPX310W3J5wGd7jGzJPeik4PkhW1AUukbzMrhc2aYfm09nnzrH1JPIgldyRvWcMs
	 pD+NeUKw4VQCS+HTwtJ75p67fSuoyB33PWO/Zr6qkCKgjlRw+ed7CjvwZU48tWlMkf5me
	 y5tNxQM2706jIccJNhvBr102GI+OYVSlQ9LLEg/Msb12mtPHIvHyf5Gc+6vGwtSvndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJF4Lf3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FAF606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 10:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJF4Lf3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034041F000DA;
	Wed, 23 Dec 2026 10:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020861;
	bh=HH8LWfSB+2dZHeRsoS2T+HIK+6r2JVWpg4ZiHOoyFuc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gJF4Lf3NLfz3/etP2ZZhkNHWFU8HC4luF5Y5MzgFKmi6R3aHdP+R5lK9y6Qhq6aXN
	 BcmaYz/0T9cuU/HFxeBYs8Rf1z5wwlw/jO5uxVYgN0adsDsR3tdjIPyaB+Pc7S+8ue
	 /Hl8wlKD9hzXNG6wkHOHO8LKKRyCWnlKmnwGx0OU4Ep5toGFXmP94iSnJXVypuJ3IF
	 ERhHyZph7Vr2EvVv+3c0wYSK9JHVvPIPEGud53nVTlUDP3tdFtjQMiKCs0yCF1CO85
	 GD0b2HfA7HPiEKwPQ+VN1NIInIDrySJt74bxv1psVSiBvfT0xMpzsI88toR010YJuy
	 5XfV6u4j1l8uw==
Message-ID: <sashiko-outbox-285901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ntfs: retry a metadata folio read that crossed a
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223100126.2087574-3-zenghongling@kylinos.cn>
References: <20261223100126.2087574-1-zenghongling@kylinos.cn>
 <20261223100126.2087574-3-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 10:14:20 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] ntfs: -EAGAIN from __ntfs_read_metadata_folio() breaks
  callers and panics
- [High] ntfs: invalidate_mapping_pages() fails to evict stale metadata
  folios
- [High] ntfs: global release retries cause read amplification and
  lcnbmp_lock convoy
- [Medium] ntfs: concurrent readers bypass stale_check in
  __ntfs_read_metadata_folio()
- [Medium] ntfs: __ntfs_read_metadata_folio() skips invalidation when
  returning -EAGAIN
- [Low] ntfs: Fixes tag cites 136760737a76 instead of b041ca562526
--

commit 8c264f89bc8b5f23e7f7c984e2f6afd6c3e55be9
Author: Hongling Zeng <zenghongling@kylinos.cn>

> ntfs: retry a metadata folio read that crossed a release
>
> ntfs_read_metadata_folio() maps the clusters of an attribute and submits
> the bio with only the runlist lock held, so a release that runs in
> between leaves the folio in the cache filled from clusters that have
> been handed to someone else. The folio stays uptodate, and a later read
> of the same offset hits the cache instead of the disk.
>
> Check the volume release count around the read and retry when it moved,
> the same count the writeback side uses. The retries are bounded so that
> a stream of releases cannot loop forever; past the bound the read fails
> rather than return a folio whose contents came from released clusters.
> ntfs_attr_readall() and the index reads of ntfs_ib_read() reach this
> path.
>
> The check covers a read that crosses a release. A folio cached before
> one is still served from the cache, and dropping those would mean
> storing the count per folio.
>
> A folio that another thread has finished reading is checked the same
> way, since this one cannot tell whose read filled it.
> ntfs_read_device_folio() serves the block device mapping, whose owner is
> not an ntfs inode, so it takes the count from the super block.
>
> Fixes: 136760737a76 ("ntfs: don't let a fatal signal interrupt metadata r=
eads")
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>

[Severity: Low]
Should the Fixes tag point to b041ca562526 ("ntfs: update iomap and address
space operations") instead of 136760737a76 ("ntfs: don't let a fatal signal
interrupt metadata reads")?

Commit 136760737a76 only added an uninterruptible wait wrapper around
metadata reads, whereas b041ca562526 introduced
ntfs_read_iomap_begin_non_resident(), where ni->runlist.lock is dropped
before the read bio is submitted.

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4d..0e4f7b199ab4d 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c

[ ... ]

> @@ -329,13 +321,14 @@ struct folio *ntfs_read_metadata_folio(struct addre=
ss_space *mapping,
>  		folio_put(folio);
>  	}
>  repeat:
> +	seq =3D atomic64_read(&vol->cluster_release_seq);
>  	folio =3D __filemap_get_folio(mapping, index, FGP_LOCK | FGP_CREAT,
>  				    mapping_gfp_mask(mapping));
>  	if (IS_ERR(folio))
>  		return folio;
>  	/* $MFT updates clear uptodate under the folio lock, so check it locked=
. */
>  	if (folio_test_uptodate(folio))
> -		goto unlock;
> +		goto stale_check;

[Severity: Medium]
Can concurrent readers still bypass stale_check and return a stale folio?

A thread that enters repeat: after a cluster release has already bumped
vol->cluster_release_seq samples the post-release seq and compares against
that instead of the seq when the bio started:

CPU0                                CPU1
__ntfs_read_metadata_folio()
  seq =3D N
  __filemap_get_folio(FGP_LOCK)
  read_folio() submits bio
  (cluster release: seq -> N + 2)
                                    __ntfs_read_metadata_folio()
                                      seq =3D N + 2
                                      __filemap_get_folio(FGP_LOCK)
  bio completes, sets uptodate,
  unlocks folio
                                      acquires folio lock
                                      folio_test_uptodate() -> true
                                      stale_check: seq =3D=3D N + 2  <-- st=
ale
                                      returns stale folio

The lockless filemap_get_folio() fast path at the top of the function has
the same gap: between bio completion and re-locking the folio, and between
folio_unlock() and invalidate_mapping_pages(), another reader can return the
uptodate stale folio directly and pin its refcount.

[ ... ]

> @@ -357,13 +350,61 @@ struct folio *ntfs_read_metadata_folio(struct addre=
ss_space *mapping,
>  		folio_put(folio);
>  		return ERR_PTR(-EIO);
>  	}
> -unlock:
> +stale_check:
> +	/* The clusters behind this read may have been released meanwhile. */
> +	if (atomic64_read(&vol->cluster_release_seq) !=3D seq) {
> +		folio_unlock(folio);
> +		folio_put(folio);
> +		if (++retry > 8)
> +			return ERR_PTR(-EAGAIN);

[Severity: Critical]
Can returning ERR_PTR(-EAGAIN) here remount the volume read-only or panic
the kernel?

ntfs_read_metadata_folio() was introduced in 136760737a76 ("ntfs: don't let
a fatal signal interrupt metadata reads") because metadata callers do not
retry transient errors and treat failures as volume errors.  No caller
handles -EAGAIN; they call ntfs_error(), which invokes ntfs_handle_error()
and sets SB_RDONLY under errors=3Dremount-ro or calls panic() under
errors=3Dpanic.

Because vol->cluster_release_seq is volume-global and __ntfs_cluster_free()
increments it before taking vol->lcnbmp_lock, concurrent unlinks or
truncates queuing on lcnbmp_lock can exhaust the 8 retries while the lock
holder reads $Bitmap pages (or while an unprivileged user runs getxattr()
via ntfs_attr_readall()).  Even under errors=3Dcontinue, multi-page updates
such as __ntfs_bitmap_set_bits_in_run() abort mid-update or fail rollback,
leaving $Bitmap inconsistent.

[Severity: Medium]
When the retry limit is reached, does returning ERR_PTR(-EAGAIN) before
invalidate_mapping_pages() leave the stale folio cached as uptodate?

Because folio_unlock() is called without clearing uptodate and invalidation
is skipped on the final mismatch, the next caller will hit the lockless
filemap_get_folio() fast path and return the stale folio without re-reading
from disk.

> +		invalidate_mapping_pages(mapping, index, index);
> +		cond_resched();
> +		goto repeat;
> +	}

[Severity: High]
Will invalidate_mapping_pages() actually evict the stale folio on a cold
read?

A newly created order-0 folio from __filemap_get_folio(FGP_CREAT) is added
to the per-CPU lru_add batch by filemap_add_folio(), holding an extra
reference.  invalidate_mapping_pages() does not drain per-CPU LRU batches,
so mapping_evict_folio() sees the elevated refcount and returns 0; it also
skips dirty or writeback folios, and find_lock_entries() omits large folios
(possible on sb->s_bdev->bd_mapping) when start =3D=3D end =3D=3D index.

Because the 0 return value is ignored and uptodate is not cleared, jumping
to repeat refreshes seq, locks the exact same un-evicted folio, passes
stale_check, and returns the stale contents to callers such as
ntfs_get_ea(), potentially exposing reassigned cluster data or corrupting
metadata.

[Severity: High]
Could retrying across a volume-global cluster_release_seq cause read
amplification and a vol->lcnbmp_lock convoy?

Unlike writeback, where a mismatch only repeats an in-memory runlist lookup,
this check spans a full storage read, so unrelated unlinks or truncates can
force up to 9x read amplification on cold metadata pages.  Worse,
__ntfs_cluster_free() increments vol->cluster_release_seq before taking
down_write(&vol->lcnbmp_lock), so freeing threads waiting on lcnbmp_lock
repeatedly invalidate $Bitmap reads issued by ntfs_cluster_alloc() under
that exclusive lock, stalling all cluster allocations and frees.

When invalidate_mapping_pages() fails to evict a dirty or batched metadata
folio, mapping_try_invalidate() also calls deactivate_file_folio(),
prematurely demoting hot metadata folios toward reclaim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223100126.2087=
574-1-zenghongling@kylinos.cn?part=3D2
