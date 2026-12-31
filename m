Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737786;
	b=IOS/qsic/dQ3VAsZzRN6wdp4VIYxAVSHybTwjwS8vPEFEHq3kzrRL2fllP03J242zHEO
	 g1F5Ys+10MBFJQoanbCg6IXM37C5Hp1VgVMA7NA/KITgtFuFtAePOg7a/enr0y2rfXmbj
	 Ma3sPA1oKurtc0qxOMI5NTSRWODvkdLw7+O5z/WcOUI9KFO+lkLI5Qg5Kc448Tdpq8Njd
	 BOdDhXTMKJ2QowAxBEaGm+VgjmUrl8UenkWsMihVrs/1QbRA5MD1J0SUwqXLtZb8jlDnV
	 fdi5/5HRHAywk996sMcOlwlhwCQs9BIsn3A5tKAkp5JLP+3AAx5rF+xtG1/orsklrCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=47i/H8g0ZlecHwacv+ynOYX+sObKbk/1VPsOQj08aV8=;
	b=HamPoAo4ZpNeOH6qcPKkYS/IQlAdX0CxAnjLAOQGDR4G/V3fXZ5KuVkP7qhNIue2Fdai
	 Wx6e/k36n2xodEKcSDoH+jrbV/OHobup9epSlsJt/fEI0WQG7e6U5sMTfOFcO9nq6V7hR
	 NQQc+4VvLwv1wuRsxgIRDhq5Et6QMFMJk1gWvUwDr5TTxntr+yuXF9Ep+FYC0k3QVkwLS
	 dGqxvUoXnBk6jDyeyj2z9hjI+LKQjHc8iRwKRlXROoRTTB2O/sOFt629DUETYqd9qQDny
	 FFHNG4HneshovvHcgHKznUMUy8JrH/jeVWPAo/aO5/Fc45JZHuNzKQmS5XeSTcCV9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T73Y9HIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF975606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 17:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T73Y9HIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7F41F000C4;
	Thu, 31 Dec 2026 17:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737786;
	bh=47i/H8g0ZlecHwacv+ynOYX+sObKbk/1VPsOQj08aV8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T73Y9HIliGWG1TtmC2Zw7rSWVONicp5rUuCeOpjX0NysAX3Zo+RXneJNRwKSVL4b/
	 IUxEaC74fIOhC5/vDKjhihlxt4Y5OPD56f7EKGu9dFsA09c4/JwLNchIW8WslVnJEy
	 Wi27gZSTdGUFu0gAIY2dKCEy6BhzwjPvS0UELS5OmjZMpVfZgklxkhJYoRTLGxpJaC
	 bfJZXsPManKuehCimmQpPC6q2EAF4/pn/v7mg5hiKGeqtFYdhYFLeTZ0YZmecgz4sU
	 6F/9pzlXBRWAPfVFDUTbCUTYqZay9XevO+VMHm4I27aQMJ38zy6DwzeJcicNyjnPrT
	 fGarLj+3EjxCA==
Message-ID: <sashiko-outbox-294116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/16] ntfs: reserve the clusters of a compression
 block before allocating
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-4-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-4-42fb848c3f49@proton.me>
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
Date: Thu, 31 Dec 2026 17:23:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: error path wipes and double-releases
  vol->dirty_clusters
- [Medium] ntfs: asymmetric locking of vol->dirty_clusters breaks
  reservation
- [Medium] ntfs: extra vol->lcnbmp_lock round-trip in
  ntfs_cb_cluster_alloc()
--

commit 92d35808e91aaa30ee90be193c14d5d12b3b3e22
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: reserve the clusters of a compression block before allocating

This commit reserves all clusters needed for a compression block in
vol->dirty_clusters before allocating runs, and passes is_dealloc=3Dtrue to
ntfs_cluster_alloc() so each run consumes from that reservation.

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
Does taking vol->lcnbmp_lock here actually keep the availability check and
vol->dirty_clusters reservation atomic against delayed allocation?

Delayed-allocation writers do not hold vol->lcnbmp_lock when checking space
or updating vol->dirty_clusters.  ntfs_write_simple_iomap_begin_non_residen=
t()
calls ntfs_available_clusters_count() and later calls
ntfs_hold_dirty_clusters() without vol->lcnbmp_lock, and
ntfs_non_resident_dealloc_clusters() releases dirty clusters unlocked too:

CPU0 (buffered write)               CPU1 (compressed write)
ntfs_write_simple_iomap_begin_...()
  ntfs_available_clusters_count()
    sees 20 free, 0 dirty
                                    ntfs_cb_cluster_alloc()
                                      down_write(&vol->lcnbmp_lock)
                                      ntfs_available_clusters_count()
                                        sees 20 free, 0 dirty
                                      ntfs_hold_dirty_clusters(vol, 16)
                                      up_write(&vol->lcnbmp_lock)
  ntfs_hold_dirty_clusters(vol, 16)
    <-- dirty_clusters is now 32 with only 20 free

Because ntfs_cb_cluster_alloc() now passes is_dealloc=3Dtrue to
ntfs_cluster_alloc(), it skips subtracting vol->dirty_clusters and can
consume physical clusters promised to delayed-allocation files, causing
-ENOSPC during asynchronous writeback.

In addition, ntfs_available_clusters_count() reads vol->free_clusters and
vol->dirty_clusters in two separate atomic64_read() calls, so an unlocked
buffered writer can pair pre-allocation free_clusters with post-allocation
dirty_clusters while ntfs_cluster_alloc() updates them.

Holding vol->lcnbmp_lock once across an internal unlocked allocation loop
(with rollback via ntfs_cluster_free_from_rl_nolock()) would serialize
competing compressed writers without reusing vol->dirty_clusters or passing
is_dealloc=3Dtrue.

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
Can this error path double-release vol->dirty_clusters after
ntfs_cluster_alloc() already zeroed it?

Inside ntfs_cluster_alloc(), early free_clusters < count failures jump to
out_restore without touching vol->dirty_clusters, but failures in the
allocation loop (such as -EIO from ntfs_read_metadata_folio(), -ENOMEM, or
bitmap-exhaustion -ENOSPC) jump to out and wipe the counter before dropping
vol->lcnbmp_lock:

fs/ntfs/lcnalloc.c:ntfs_cluster_alloc() {
    ...
	atomic64_set(&vol->dirty_clusters, 0);

out_restore:
	up_write(&vol->lcnbmp_lock);
    ...
}

When that happens, all active reservations on the volume are cleared, and
ntfs_cb_cluster_alloc() cannot distinguish the two error paths so it
reacquires vol->lcnbmp_lock and subtracts count - got from any new
reservations taken in the lock gap.  Conversely, an unrelated
ntfs_cluster_alloc() failure clears an in-progress ntfs_cb_cluster_alloc()
reservation mid-loop while remaining iterations still pass is_dealloc=3Dtru=
e,
leading to space over-commitment, spurious -ENOSPC errors, and inaccurate
statfs free-space reporting.

[Severity: Medium]
Is the extra volume-global vol->lcnbmp_lock round-trip on every compression
block avoidable?

Every compressed block write now acquires and releases vol->lcnbmp_lock
exclusively and updates vol->dirty_clusters (which shares a cacheline with
vol->free_clusters and vol->free_mft_records) right before
ntfs_cluster_alloc() reacquires the same lock, doubling global lock
acquisitions on the common unfragmented single-run path.  On error, this
path also takes and drops vol->lcnbmp_lock just before
ntfs_cluster_free_from_rl() takes it again instead of using
ntfs_cluster_free_from_rl_nolock().

Because vol->lcnbmp_lock is held exclusively across synchronous $Bitmap
writeback in ntfs_file_fsync() and ntfs_dir_fsync() as well as bitmap reads
and allocations, these extra round-trips amplify volume-wide contention and
queueing stalls.  Allocating all runs of a compression block under a single
vol->lcnbmp_lock hold would avoid both the extra lock acquisition and the
vol->dirty_clusters cacheline traffic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ntfs-co=
mpress-fix-v9-0-42fb848c3f49@proton.me?part=3D4
