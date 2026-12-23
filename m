Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021242;
	b=ye2vcOgWr5EIpiZeyv6Zqdkv8j1bt97mNqW6lrJekK6VGGmWcivUCr8M8KcBcMw19KEw
	 qP5CP00rrSh5vOh7ov8aXj3IiZwZKSm1tneWKxVkM5fhZmXuNoFAGP8AtBIq48LAHk753
	 T34s+bb9kE+pHMP1wx76t/4/A3iWmfVPMWueDpuIvQOdiS0S78py+z+ymwo1O+ZPSIqz8
	 PwM54QOjvPwTphcvZxCTGToWkY1V4ZEDv1V6q5+biofLxDIU0VzD1pXQXfASo7zOee/nq
	 UJQVSt9XQapUtc3e5zF43dz4rqQJcivVdduqM4D9yhzut77XhltAnQa9yl8k/1MmkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EwxajnDUbhu9UnE2QqGH3CumGCjZgt7JENUqmw+KyiM=;
	b=C0GO+Bdh08IcYzCPIuXKXWo5cxPvNx0pHH2rP4HYT+VmyvGzuqib2yVWs4NvAxCRJimo
	 CHa+yPc5+cioC6TnQeF6JtwDl/NchizdxHSK2PPqg70xTXU/I25SQkmfggXm9gAdyuIhL
	 n/Spwap1IsQcU/j/RTBbnsG+pNHiCDhxRJb7JpE9lG5vAjUgdz+ByDOyyioPynEW9jDmF
	 itHtYqET12ajfriH/v9BFXEdk/+eFiqIOVkqmsR49snDdnrJcJw3GPZoelh0s1KsMlZSr
	 ceuAIGGQ0eWrINDzWB9x7rSg6AXMZRLn5uJpaJdBYgQI+Il3T9WuWCvrEyPf8A+IbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZ+HsKzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB0C606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 10:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZ+HsKzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9EDD1F000D9;
	Wed, 23 Dec 2026 10:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021241;
	bh=EwxajnDUbhu9UnE2QqGH3CumGCjZgt7JENUqmw+KyiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZ+HsKzKxCAGedEk6QZ+5GOBDbiB54ZjZ40LYIb420Ry74OljXgZq0qc4XYA5wnEH
	 Cnlx9rAf9UQqUUv6R0+Vdfm/ViQIwRtLkeI/cgZiLdOVLit2JYygEoEHA2685+ery7
	 OGOe24zpA4u0Hw3DENqJ5Gzk0TieCKbyWlMTLaazCgkSjrtj6Y39am+0sjucOxzse9
	 sGnCBpgAuaYk5EMit6BXyVcN/ivvYUHwr8G2dDWTueB+TG8ERR8Ey+T0Ypf5VsttYO
	 ToQQnzGL+nJ7LrFAzowIxuGYsvlzuLItmh37NsZV1eLEQK1Ac8Nk8/iko0YGzgR/rs
	 2SAsV4h1pE5PQ==
Message-ID: <sashiko-outbox-285908@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ntfs: don't reuse a cached writeback mapping across
 releases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223100126.2087574-2-zenghongling@kylinos.cn>
References: <20261223100126.2087574-1-zenghongling@kylinos.cn>
 <20261223100126.2087574-2-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 10:20:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] ntfs: cluster_release_seq misses non-release runlist
  changes in writeback
- [Medium] ntfs: volume-wide cluster_release_seq causes writeback
  invalidation storms
- [Medium] ntfs: cacheline false sharing on cluster_release_seq in
  ntfs_volume
- [Low] ntfs: commit message misstates mrec_lock synchronization and seq
  scope
--

commit 41bc4ed873da8c83ada62f6b54167a09d2aa4b8c
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: don't reuse a cached writeback mapping across releases

This commit adds a volume-wide cluster_release_seq counter and stores it in
wpc->iomap.validity_cookie so ntfs_writeback_range() remaps cached extents
after clusters are released.

> The count is bumped both before and after a release, because a mapping
> taken while the clusters are being handed back has to be caught by the
> second bump. The three release paths all end in
> ntfs_inc_free_clusters(), which carries it. The bump before the release
> is enough on its own only because the writeback path maps under the same
> mft record lock that releases the clusters, which leaves nothing to
> observe in between.
>
> The count is per volume: two of the three release paths only have the
> volume at hand. A release then invalidates cached mappings of other
> attributes as well, at the cost of one extra mapping per affected range.

[Severity: Low]
Is this description of mrec_lock serialization and the release paths
accurate?

The last sentence of the third paragraph contradicts the first sentence, and
the claim that writeback maps under the same mft record lock as cluster
release does not hold for non-named-stream attribute inodes (such as
$MFT/$BITMAP or $INDEX_ALLOCATION).  For those inodes,
ntfs_write_iomap_begin_non_resident() locks ni->mrec_lock while release
paths lock base_ni->mrec_lock, and ntfs_mft_bitmap_extend_allocation_nolock=
()
can also reach undo_alloc without holding any mrec_lock if
map_mft_record(mft_ni) fails.

In the fourth paragraph, ntfs_mft_bitmap_extend_allocation_nolock() already
has mftbmp_ni and holds mftbmp_ni->runlist.lock, so only one of the three
release paths lacks the owning ntfs_inode.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 616a40a7925ab..959d4439ba46d 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -856,7 +856,11 @@ DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntfs=
_dio_iomap_begin,
>  static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
>  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
> -	if (offset < wpc->iomap.offset ||
> +	u64 seq =3D atomic64_read(&NTFS_I(wpc->inode)->vol->cluster_release_seq=
);
> +
> +	/* Read before the mapping: a release during it is caught. */
> +	if (wpc->iomap.validity_cookie !=3D seq ||
> +	    offset < wpc->iomap.offset ||
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length) {
>  		int error;
> =20
> @@ -866,6 +870,7 @@ static ssize_t ntfs_writeback_range(struct iomap_writ=
epage_ctx *wpc,
>  				NTFS_IOMAP_FLAGS_WRITEBACK);
>  		if (error)
>  			return error;
> +		wpc->iomap.validity_cookie =3D seq;
>  	}
> =20
>  	return iomap_add_to_ioend(wpc, folio, offset, end_pos, len);

[Severity: Critical]
Can ntfs_writeback_range() still reuse a stale wpc->iomap after runlist
mutations that do not release clusters?

CPU0 (writeback)                  CPU1 (fallocate)
ntfs_writeback_range()
  seq =3D read(cluster_release_seq)
  __ntfs_write_iomap_begin()
  validity_cookie =3D seq
  iomap_add_to_ioend(folio 0)
                                  ntfs_insert_range()
                                    ntfs_rl_insert_hole()
                                    (shifts VCN->LCN, seq unchanged)
                                  pwrite() dirties folio 1
ntfs_writeback_range(folio 1)
  validity_cookie =3D=3D seq
  iomap_add_to_ioend(folio 1)  <-- writes to wrong shifted cluster

WB_SYNC_NONE writeback does not hold inode_lock or filemap_invalidate_lock,
so FALLOC_FL_INSERT_RANGE via ntfs_non_resident_attr_insert_range() ->
ntfs_rl_insert_hole() shifts subsequent VCN-to-LCN mappings without bumping
vol->cluster_release_seq, causing silent data corruption.

The same happens when a concurrent buffered write
(ntfs_write_simple_iomap_begin_non_resident()) or
fallocate(FALLOC_FL_KEEP_SIZE) (ntfs_attr_fallocate()) allocates inside a
cached IOMAP_HOLE without bumping vol->cluster_release_seq.  Writeback
reuses IOMAP_HOLE, iomap_add_to_ioend() skips I/O, and
iomap_writeback_folio() clears the dirty state, causing silent data loss or
exposing unzeroed disk blocks allocated past initialized_size.

Similarly, ntfs_attrlist_repack() swaps attr_ni->runlist.rl to new_rl and
drops runlist.lock before calling ntfs_cluster_free_from_rl(vol, old_rl)
without draining writeback, leaving vol->cluster_release_seq unchanged while
concurrent writeback can still queue an ioend targeting old_rl.

A per-inode runlist sequence counter incremented under ni->runlist.lock on
every runlist mutation and captured under ni->runlist.lock during mapping
would cover all three cases.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 7e00016f42ade..e3ad458d7cf81 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c
> @@ -44,6 +44,8 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume=
 *vol,
>  	if (!rl)
>  		return 0;
> =20
> +	atomic64_inc(&vol->cluster_release_seq);
> +
>  	if (!NVolFreeClusterKnown(vol))
>  		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> =20
> @@ -886,6 +888,8 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const =
s64 start_vcn, s64 count,
>  	if (start_vcn < 0 || count < -1)
>  		return -EINVAL;
> =20
> +	atomic64_inc(&vol->cluster_release_seq);
> +
>  	if (!NVolFreeClusterKnown(vol))
>  		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> =20

[Severity: Medium]
Does bumping a volume-wide vol->cluster_release_seq here cause writeback
invalidation storms on unrelated inodes?

Every cluster release anywhere on the volume bumps vol->cluster_release_seq
twice (here and in ntfs_inc_free_clusters()), including no-op -ENOENT or
sparse-only calls in __ntfs_cluster_free() and unattached allocation
rollbacks in ntfs_cluster_free_from_rl_nolock().  Under multi-file workloads
mixing writeback with unlink or truncate churn, unrelated writeback streams
are repeatedly forced off the lock-free cached fast path into
__ntfs_write_iomap_begin() -> ntfs_attr_map_cluster(), taking mrec_lock and
exclusive runlist.lock and doing a full MFT lookup up to once per folio.

[ ... ]

> diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
> index ed5c0ccb9cd9f..3155ad6d8e316 100644
> --- a/fs/ntfs/volume.h
> +++ b/fs/ntfs/volume.h

[ ... ]

> @@ -161,6 +162,7 @@ struct ntfs_volume {
>  	bool nls_utf8;
>  	wait_queue_head_t free_waitq;
>  	atomic64_t free_clusters;
> +	atomic64_t cluster_release_seq;
>  	atomic64_t free_mft_records;
>  	atomic64_t dirty_clusters;
>  	u8 sparse_compression_unit;

[Severity: Medium]
Does placing cluster_release_seq between free_clusters, free_mft_records,
and dirty_clusters cause cacheline false sharing on the writeback fast path?

ntfs_writeback_range() now reads vol->cluster_release_seq on every dirty
folio, while concurrent allocations and buffered writes continuously dirty
free_clusters (in ntfs_cluster_alloc()), dirty_clusters (in
ntfs_write_simple_iomap_begin_non_resident()), and free_mft_records (in
ntfs_mft_record_alloc()) on the same cacheline, causing cross-CPU cacheline
bouncing even when no clusters are released.  Moving cluster_release_seq to
its own cacheline (or tracking mutations per inode) would avoid this
contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223100126.2087=
574-1-zenghongling@kylinos.cn?part=3D1
