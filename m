Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958315;
	b=VhQeqQaufgxoxgsO+IxgWp08/YbqkM1StpLoBkzJqSimaC6+SKpBIjRU6qilKlI3l8jX
	 si8TeCjMI5Gij6hEvgBqHcsTW3kAVtxlIivQIbh6LaEVfLMKSvmsKWkbE2MPTkPmM3u1d
	 iACv5aRXcIomA0xjNorwwjFJhS+rNlSIedHdwTsi8Nut1gPHJ6mmTmI4Lv5SQTAvKME6N
	 BEvO3KSy//nTGa5An5Ipxsg+lFriftXmM2Ips2I+SyGvnp7qzTYMw8qUrdHysYIxoY2U7
	 W+/NDZx2nXrtQ6AZZW6vuSj0zqcGU02YQnNxM6TwABSspNPAj6+nLUcwte7CSp4aVeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tXuvtY3v5yBLV7l0xDScowA9HGac++yNXqU3t6Z+ACk=;
	b=rTOnQFAmJoXuJkiST04S73aMgupk/Vz0m+KAYBmBC8jpRj+qfFdep1/hxjMfXdpchPr9
	 UDHPoE1qGN8JWKYA/NCUN54Hrt6kkqY1P01YnmMvepnuf4r6nefXMU69yIgNLvjyyn6wO
	 zl1Ik3BmfA8C16pGNdb6H/mxPdiWwstutn/hu+8X56tu0MH+jAmvGQveYGHugorWaZ9cq
	 qmzy2CDBJ4khN6IY14QBHI6ovSJvIoNgCUDEyQrqj5gWHW7Q9DbD5rmdR1AIGOYYAGCaG
	 srgiBapDGHtwc7nfYEdutvjz6zIUtb15wdXBLEB3IFo9ZXREUAHFQI87zXbmuSSdCBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTK08ZBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9FD606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTK08ZBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915811F000D9;
	Tue, 22 Dec 2026 16:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958315;
	bh=tXuvtY3v5yBLV7l0xDScowA9HGac++yNXqU3t6Z+ACk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BTK08ZBZgnVvUctsoD7i2BG0jzH2ApFfb27KG66d9/ce4VZMw41ln5bsD449hVj1M
	 E+/Y0Xa3ieQoL+xS0kbXp8fgfD5WiezWys19/fYg4Ha4cm/Z6OCftYSmxVg0xVyCWw
	 a+jyHzn6H0nGrJj0gRqI4ohjRsgM2C08HrQa2YPwgE5OYRqryT228n1Jx26nFACIqO
	 wiI7cMnHVCL4Ju7VWovMj6DwAcXwrEusl7TyEbo4zYxhJ5dEjiBa7ewA79DC3jLXm4
	 F7OKDWRFf/hU3Cy5JeRxs/WWOZrnNActMOBWJHC5tqPOlBAM/2i/6iHpLdF69edEi9
	 tfIJ2i4H2+JYg==
Message-ID: <sashiko-outbox-284637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/16] ntfs: reserve the clusters of a compression
 block before allocating
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-3-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
 <20261222-b4-ntfs-compress-fix-v8-3-5d8186590318@proton.me>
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
Date: Tue, 22 Dec 2026 16:51:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: error path wipes and double-releases
  vol->dirty_clusters
- [Medium] ntfs: asymmetric locking and stale free_clusters check break
  reservation
- [Medium] ntfs: extra vol->lcnbmp_lock round-trip per block in
  ntfs_cb_cluster_alloc()
--

commit 438349e605fe201ba4d33eb2980027fece735849
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: reserve the clusters of a compression block before allocating

This commit reserves all clusters for a compression block in
vol->dirty_clusters under vol->lcnbmp_lock before allocating runs in
ntfs_cb_cluster_alloc(), then allocates each run with is_dealloc=3Dtrue
and releases any remaining reservation on error.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index f5317fbc51c60..79f81ed79244e 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
[ ... ]
> @@ -1362,13 +1364,28 @@ static struct runlist_element *ntfs_cb_cluster_al=
loc(struct ntfs_volume *vol,
>  		return ERR_PTR(-ENOMEM);
> =20
>  	/*
> -	 * Compressed data is written right away and never reserved delayed
> -	 * allocation: the clusters reserved for other files are not free.
> +	 * The clusters reserved for the delayed allocation of other files are
> +	 * not free.  The lock keeps the check and the reservation together.
>  	 */
> +	if (!NVolFreeClusterKnown(vol))
> +		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> +	down_write(&vol->lcnbmp_lock);
> +	if (ntfs_available_clusters_count(vol, count) < count) {
> +		up_write(&vol->lcnbmp_lock);
> +		kvfree(rlc);
> +		return ERR_PTR(-ENOSPC);
> +	}
> +	ntfs_hold_dirty_clusters(vol, count);
> +	up_write(&vol->lcnbmp_lock);

[Severity: Medium]
Does taking vol->lcnbmp_lock around ntfs_available_clusters_count() and
ntfs_hold_dirty_clusters() actually keep the check and reservation atomic?

Delayed-allocation writers in ntfs_write_simple_iomap_begin_non_resident()
check available space and hold or release vol->dirty_clusters without taking
vol->lcnbmp_lock, and ntfs_non_resident_dealloc_clusters() also releases it
unlocked:

CPU0                                  CPU1
ntfs_write_simple_iomap_begin_non_resident()
  ntfs_available_clusters_count()
                                      ntfs_cb_cluster_alloc()
                                        down_write(&vol->lcnbmp_lock)
                                        ntfs_available_clusters_count()
                                        ntfs_hold_dirty_clusters()
                                        up_write(&vol->lcnbmp_lock)
  ntfs_hold_dirty_clusters()  <-- over-reserves past vol->free_clusters

ntfs_available_clusters_count() also reads vol->free_clusters and
vol->dirty_clusters separately, so an unlocked reader can see a torn pair
while ntfs_cluster_alloc() converts a reservation into allocated clusters,
and concurrent calls to non-atomic ntfs_release_dirty_clusters() can
underflow vol->dirty_clusters below zero or zero out an active reservation.

In addition, ntfs_cluster_alloc() reads vol->free_clusters before taking
vol->lcnbmp_lock, so a waiting is_dealloc=3Dfalse caller can bypass -ENOSPC
with a stale free count and steal clusters reserved by
ntfs_cb_cluster_alloc().

Over-committing clusters causes compressed writes or delayed-allocation
writeback to fail later with -ENOSPC and corrupts free-space accounting.
Holding vol->lcnbmp_lock across the run-by-run allocation of a compression
block would serialize competing writers without touching vol->dirty_clusters
or passing is_dealloc=3Dtrue.

>  	while (got < count) {
> +		/* This takes the clusters out of the reservation. */
>  		rl =3D ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
> -					DATA_ZONE, false, true, false);
> +					DATA_ZONE, false, true, true);
>  		if (IS_ERR(rl)) {
> +			down_write(&vol->lcnbmp_lock);
> +			ntfs_release_dirty_clusters(vol, count - got);
> +			up_write(&vol->lcnbmp_lock);
>  			if (n && ntfs_cluster_free_from_rl(vol, rlc))
>  				ntfs_error(vol->sb, "Failed to free hot clusters.");
>  			kvfree(rlc);

[Severity: Medium]
Can this error path wipe concurrent reservations and double-release
count - got from vol->dirty_clusters?

When ntfs_cluster_alloc() fails in its allocation loop (for example -EIO
from ntfs_read_metadata_folio(), -ENOMEM, or -ENOSPC after exhausting all
zones), it resets vol->dirty_clusters for the whole volume before dropping
vol->lcnbmp_lock:

fs/ntfs/lcnalloc.c:ntfs_cluster_alloc() {
	...
	atomic64_set(&vol->dirty_clusters, 0);

out_restore:
	up_write(&vol->lcnbmp_lock);

Because the early free_clusters < count check jumps straight to out_restore:
without clearing vol->dirty_clusters, ntfs_cb_cluster_alloc() cannot tell
whether its reservation was already wiped.  When the out: path ran, all
concurrent reservations were zeroed and reacquiring vol->lcnbmp_lock to
release count - got then subtracts from or zeroes fresh reservations taken
in the unlocked window.

Similarly, any unrelated ntfs_cluster_alloc() error wipes an active
ntfs_cb_cluster_alloc() reservation mid-loop, and non-atomic
ntfs_release_dirty_clusters() still races with unlocked callers in
fs/ntfs/iomap.c and fs/ntfs/inode.c, leading to cluster over-commitment,
spurious -ENOSPC, and inaccurate statfs free-space reporting.

[Severity: Medium]
Is the extra vol->lcnbmp_lock round-trip and vol->dirty_clusters traffic per
compression block necessary on the common unfragmented path?

Every compressed write now acquires and drops the volume-global
vol->lcnbmp_lock to reserve clusters and immediately reacquires it in
ntfs_cluster_alloc(), doubling lock acquisitions on contiguous blocks and
adding atomic updates to vol->dirty_clusters (which shares a cacheline with
vol->free_clusters and vol->free_mft_records).  Because vol->lcnbmp_lock is
held across $Bitmap writeback in ntfs_file_fsync() and ntfs_dir_fsync() as
well as bitmap reads, this increases contention and latency stalls under
concurrent volume I/O.

On the error path, vol->lcnbmp_lock is also dropped right before
ntfs_cluster_free_from_rl() reacquires it instead of calling
ntfs_cluster_free_from_rl_nolock() under one lock hold.  Allocating the runs
of a compression block under a single vol->lcnbmp_lock hold (or only
reserving the remainder when a first run comes up short) would avoid the
extra lock round-trip on unfragmented writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v8-0-5d8186590318@proton.me?part=3D3
