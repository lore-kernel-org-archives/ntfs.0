Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945169;
	b=LjWoiuK/a5FY99fiw/QbRD4KZnpWFt90IQwXUf/YQtQMd8CAljRxueSPfXwjyXyAOttU
	 S5zYzoT+5IdqLyC3nwOkrgkJb9Tp6M/o/+R9FQO94opXve27EJFWlwwkMtsdDfF0Ml1Bc
	 7bQM2t60Bn9shWxhd+9GbUhp7WnvTxFKFgw1dyx6jndN+PRqRrnODYPIPvYYzVtUdJtvj
	 q4kdvp5b0hL1mlZvOAkld3IJzv4tB5nrZ4FNDUTZV++0Plcw2DyGNAN3ZSQjEJgYPwXl4
	 /iLhFyBrE6wT2eH5DJ1P63Gc0WnebNCwFt6xH9+JxG2P+zAXEEhuN0Eia35h8+YzgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0lON1a8+9lQF9oGi3QCekkX8R89PTWMB+q0mMdeHhbE=;
	b=ah6XxjqMwHALxY6Scm0eJ1sLRyf70JTgWfhxcoS9czvB8rLF81Ht4Vza5y/pTJtrdgaV
	 QnV1VdEDrOSH4nm4Nb5Zcn+wPUh/2aD0OP2EGMdnb7l2CeXVyf7GQJIod1cZlb+qSAiv6
	 0P/XXUwy6dB/mwIVI5/6UYIyX0gyZ/dwq1n5rNOZGYVq1pfe1xRVUYJ5yPxCQsHQnrcrV
	 GYgKWBTzSfyfokTquG+OG1rPS/XQcj7GreOxwkvZPw9OejTG3rwVsEA2SMF/eemV6/MTY
	 iNY5ZHvePdkJ7is80CMGGTw9HNvDeMjiwZn1h6u9f0Ng02Ti1AtRjPBRCL/1YhcAKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYi9Uys3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5548606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYi9Uys3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2BE1F000D9;
	Tue, 22 Dec 2026 13:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945169;
	bh=0lON1a8+9lQF9oGi3QCekkX8R89PTWMB+q0mMdeHhbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYi9Uys3Q/1JmQr0W5pV1ekTNYIppEIiVNb6rhzQFVvbBx38s8ityWRAVxmLYx0gb
	 adGIR5+WBWNOXnsdUh5f9WWKnhYS2xF71gEOqAesJ06wSoGwObMhq89N+3/WzBTBDX
	 dcTZEHrYUqKfFKJmbDw3HKMXQWfJznSUhNdokAF6n6m9n+CFU0A49ErX3G9nC0mF7V
	 JsGQWjNFZTpwRC5b5Tawg12igyaifyVCehNP1l3t/6hszmuZmAzMnrEzWP6hkIIwTT
	 c+QxZIl/cdyCiN9tA4e6ezfw6OIdEyyOeUs5m2AvvNe7YAkMra9X+RP4SjW53tW6GA
	 +wn7oRlMF/WqQ==
Message-ID: <sashiko-outbox-284367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/14] ntfs: reserve the clusters of a compression
 block before allocating
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-3-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-3-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:12:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: error path wipes and double-releases
  vol->dirty_clusters
- [Medium] ntfs: asymmetric locking and stale free_clusters check break
  reservation
- [Medium] ntfs: extra vol->lcnbmp_lock round-trip per block in
  ntfs_cb_cluster_alloc()
--

commit 5635a234ff68c2afd1f9227ad08c676204b6e381
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: reserve the clusters of a compression block before allocating

This commit reserves all clusters needed for a compression block in
vol->dirty_clusters under vol->lcnbmp_lock before allocating its runs,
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
Does holding vol->lcnbmp_lock here actually keep the check and
reservation atomic against other callers?

Delayed-allocation callers in ntfs_write_simple_iomap_begin_non_resident()
check ntfs_available_clusters_count() and call ntfs_hold_dirty_clusters()
without taking vol->lcnbmp_lock, and ntfs_clear_extent_inode() also calls
ntfs_release_dirty_clusters() without it:

CPU0                          CPU1
ntfs_cb_cluster_alloc()       ntfs_write_simple_iomap_begin_non_resident()
                                ntfs_available_clusters_count()
  down_write(&vol->lcnbmp_lock)
  ntfs_available_clusters_count()
  ntfs_hold_dirty_clusters()
  up_write(&vol->lcnbmp_lock)
                                ntfs_hold_dirty_clusters() <-- over-reserves

This lets vol->dirty_clusters exceed vol->free_clusters and cause
spurious -ENOSPC failures during allocation.  Because
ntfs_release_dirty_clusters() does a non-atomic atomic64_read() followed
by atomic64_set(..., 0) or atomic64_sub(), concurrent unlocked releases
can also drive vol->dirty_clusters negative or zero out an active
reservation.

Separately, ntfs_cluster_alloc() reads vol->free_clusters before taking
vol->lcnbmp_lock and subtracts vol->dirty_clusters after taking it when
is_dealloc is false.  A waiting is_dealloc =3D=3D false caller (such as an
attribute extension or MFT allocation) can bypass the -ENOSPC check using
a stale free_clusters count and steal clusters reserved by
ntfs_cb_cluster_alloc().

> =20
>  	while (got < count) {
> +		/* This takes the clusters out of the reservation. */
>  		rl =3D ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
> -					DATA_ZONE, false, true, false);
> +					DATA_ZONE, false, true, true);
>  		if (IS_ERR(rl)) {
> +			down_write(&vol->lcnbmp_lock);
> +			ntfs_release_dirty_clusters(vol, count - got);
> +			up_write(&vol->lcnbmp_lock);

[Severity: Medium]
Can this error path wipe concurrent reservations and then double-release
vol->dirty_clusters?

When ntfs_cluster_alloc() fails inside its allocation loop (for example
-EIO from ntfs_read_metadata_folio() or -ENOMEM from kvzalloc()), its out:
path unconditionally executes atomic64_set(&vol->dirty_clusters, 0) before
releasing vol->lcnbmp_lock, wiping every other writer's reservation on the
volume.  Early failures (free_clusters < count) jump to out_restore:
without touching vol->dirty_clusters, so the caller cannot tell whether
the counter was already zeroed:

CPU0                                CPU1
ntfs_cb_cluster_alloc()
  ntfs_cluster_alloc()
    ... (fails with -EIO)
    atomic64_set(&vol->dirty_clusters, 0)
    up_write(&vol->lcnbmp_lock)
                                    ntfs_cb_cluster_alloc()
                                      down_write(&vol->lcnbmp_lock)
                                      ntfs_hold_dirty_clusters()
                                      up_write(&vol->lcnbmp_lock)
  down_write(&vol->lcnbmp_lock)
  ntfs_release_dirty_clusters(...)  <-- wipes or subtracts CPU1's reservati=
on

This corrupts volume-wide reservation accounting, permitting cluster
over-commitment, spurious -ENOSPC failures on concurrent writes, and
inaccurate statfs free-space reporting.

>  			if (n && ntfs_cluster_free_from_rl(vol, rlc))
>  				ntfs_error(vol->sb, "Failed to free hot clusters.");

[Severity: Medium]
Is the extra vol->lcnbmp_lock round-trip on every compression block
avoidable?

Every compressed block write now acquires and releases the volume-global
vol->lcnbmp_lock and updates vol->dirty_clusters just before
ntfs_cluster_alloc() immediately reacquires the same lock, doubling global
lock acquisitions in the common unfragmented single-run case.  The error
path also drops vol->lcnbmp_lock right before ntfs_cluster_free_from_rl()
reacquires it instead of calling ntfs_cluster_free_from_rl_nolock() under
one lock hold.

Because vol->lcnbmp_lock is held across synchronous $Bitmap writeback in
ntfs_file_fsync() and ntfs_dir_fsync() as well as bitmap reads and cluster
allocations, the extra round-trip increases global lock contention and
stalls on concurrent workloads.  Allocating all runs of the block under a
single vol->lcnbmp_lock hold, or only reserving the remainder if the first
run comes back short, would avoid the extra lock round-trip and
vol->dirty_clusters updates on the contiguous path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D3
