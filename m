Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998736;
	b=pCDyKuxdSEEfbIkdg7gOW0ee+nNlTB/1WoEMAVVZ3269uX0JFEv39de6jHDYe47Tjkh0
	 HlfQlikCLkqtpSW/FhEBExtph9GvMPDkkUNZYyefHjyOcEcxS1Ps82wRp8qeWheAsid1E
	 K0pyK1rdpOawpJ5CSchGapw3M940fFYTpDb9aqov1ClQyVLnPCH9foELYLK6N9UwauXZN
	 vd/gsKYLwmRJNCLA6/zn+P6V/6DAuS9Vk6jv5bh+pEz2pHfRB/lP/LtZz7MxZXtUl3T2l
	 k767XeuOGOTjEgEvmE3DKLtdA/kcGtG4cSgJ6o/1pHSzZseNHOxfOsKLltir0h5mcTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+JG9KaleDrxb6H7Kwe6Z/r0yb7CDRWI27CPboN5coI=;
	b=1CLd17TQJ4c+UDSV3tACuZ6Vx29SU7Ot5BHLjc3k5mGbTdXyL9MLYGS0mw1Mt0Fvh2Y/
	 ERvrbMx3fGcI9ljrv4hbCz7g7zwybyBb8gBy5B3VCg90Cm2emxwIksQeZRGBHiKCpQMy5
	 hiH9N/2S98Qb0vi79C7F0XtLl1Hq8O49FZdfP9V8khAZWp0w2CTyhkiSVEE07H1QIAyUR
	 +r13ozfpIhHxhStnNXCYbFuzVItGV14EGHbpiWz0YuGHFnRWmAAURbKZu9IzQVTl7tdx7
	 mDzqI051gjCwB0c8SKHRb2OHxCxcXeSJL6iKiPjBDTiSzyzms/37AIMOYR13Zkvr8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSUVNa+L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBCE606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 14:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSUVNa+L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4031F0092B;
	Fri, 11 Dec 2026 14:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998736;
	bh=s+JG9KaleDrxb6H7Kwe6Z/r0yb7CDRWI27CPboN5coI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FSUVNa+Ltdg2Zkr9YhHwSrmNPIeYUcG/4hbQE6vZGjnZ13Owobxd/eY/lkXt+8QVX
	 2UJ2JjjoBCwKgNozxSXGDA0UItaUyFcizm8KSLbu659YJBuFzMQsQ4vJAF/ZthMqc1
	 1rx1IvvkvwBHMm6dwLMFLOj0PRpp6KaMLbm4AQfzX6AOB1TTS0chhURWyeRlSyipm5
	 aRcGojKH8LPSPTZQkQ2ehBsvG84Wp9a4ZZkre7omegctQ0TnOPHhZ461LpkKe76i6f
	 FDcH3Em6Uu0P/z+rNgFJahzp7rXMql4R0AsCemaVhjtKEhMp7+Mq2St7dR/ln8Oaw0
	 1QnECtI39F2wA==
Message-ID: <sashiko-outbox-263649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 18/18] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-18-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-18-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 14:18:55 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: unreserved ntfs_write_cb() steals dirty_clusters and
  underflows count
- [Medium] ntfs: is_dealloc alloc double-counts clusters causing
  spurious -ENOSPC
- [Medium] ntfs: per-cluster spinlock acquisition in
  ntfs_cluster_alloc() inner loop
- [Medium] ntfs: per-cluster spinlock and locked atomics in
  ntfs_cluster_alloc()
--

commit ca0763710c7659d7c253f3876b50e94cc9c1d51c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit replaces ntfs_available_clusters_count() with
ntfs_reserve_clusters(), serializing updates to free_clusters and
dirty_clusters under a new cluster_count_lock spinlock.  It also makes
non-delalloc cluster allocations reserve clusters before taking
lcnbmp_lock and convert them atomically via ntfs_take_reserved_clusters().

[ ... ]

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 2fbc24e4c6410..ba54f9d287883 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c

[ ... ]

> @@ -219,14 +219,20 @@ struct runlist_element *ntfs_cluster_alloc(struct n=
tfs_volume *vol, const s64 st
> =20
>  	if (!NVolFreeClusterKnown(vol))
>  		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> -	free_clusters =3D atomic64_read(&vol->free_clusters);
> +
> +	/*
> +	 * Delayed allocation has reserved its clusters already. Reserve the
> +	 * others here, so that a buffered write cannot reserve the same free
> +	 * clusters while the bitmap search below takes them.
> +	 */
> +	if (!is_dealloc && ntfs_reserve_clusters(vol, count, false) < 0) {
> +		memalloc_nofs_restore(memalloc_flags);
> +		return ERR_PTR(-ENOSPC);
> +	}
> =20
>  	/* Take the lcnbmp lock for writing. */
>  	down_write(&vol->lcnbmp_lock);
> -	if (is_dealloc =3D=3D false)
> -		free_clusters -=3D atomic64_read(&vol->dirty_clusters);
> -
> -	if (free_clusters < count) {
> +	if (is_dealloc && atomic64_read(&vol->free_clusters) < count) {
>  		err =3D -ENOSPC;
>  		goto out_restore;
>  	}

[Severity: High]
Can compressed writes via ntfs_write_cb() bypass ntfs_reserve_clusters(),
wipe other writers' reservations, and drive vol->dirty_clusters negative?

Compressed writes go from ntfs_file_write_iter() directly to
ntfs_compress_write() -> ntfs_write_cb() without creating delalloc runs or
reserving clusters, yet ntfs_write_cb() passes is_dealloc =3D true:

fs/ntfs/compress.c:ntfs_write_cb() {
	...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
	...
}

Because is_dealloc is true, ntfs_cluster_alloc() skips
ntfs_reserve_clusters(), ignores vol->dirty_clusters, and calls
ntfs_release_dirty_clusters(vol, rl->length) on success, erasing active
reservations held by other writers.  With this patch, non-delalloc callers
reserve in vol->dirty_clusters before taking vol->lcnbmp_lock and then
perform an unclamped subtraction in ntfs_take_reserved_clusters():

CPU0 (fallocate)                    CPU1 (ntfs_write_cb)
ntfs_cluster_alloc(..., false)      ntfs_cluster_alloc(..., true)
                                      down_write(&vol->lcnbmp_lock)
  ntfs_reserve_clusters(vol, 4)
    dirty_clusters +=3D 4
  down_write(&vol->lcnbmp_lock)
    (waits)
                                      ntfs_release_dirty_clusters(...)
                                        dirty_clusters -> 0
                                      up_write(&vol->lcnbmp_lock)
  (acquires lcnbmp_lock)
  ntfs_take_reserved_clusters(vol, 1)
    dirty_clusters -=3D 1             <-- dirty_clusters goes negative

A similar race after a wiped delalloc reservation can leave
vol->dirty_clusters persistently negative through
ntfs_mft_bitmap_extend_allocation_nolock(), which calls
ntfs_take_reserved_clusters(vol, 1) without any clamping release.  Once
dirty_clusters is erased or negative, free_clusters - dirty_clusters
exceeds actual unreserved space, allowing buffered writes to overcommit
the volume and later fail at writeback with -ENOSPC, losing accepted data.

Passing is_dealloc =3D false in ntfs_write_cb() would make compressed writes
reserve their clusters like other non-delalloc allocations.

[ ... ]

> @@ -416,7 +422,12 @@ struct runlist_element *ntfs_cluster_alloc(struct nt=
fs_volume *vol, const s64 st
>  			need_writeback =3D 1;
>  			ntfs_debug("*byte 0x%x, need_writeback is set.",
>  					(unsigned int)*byte);
> -			ntfs_dec_free_clusters(vol, 1);
> +			if (is_dealloc) {
> +				ntfs_dec_free_clusters(vol, 1);
> +			} else {
> +				ntfs_take_reserved_clusters(vol, 1);
> +				taken++;
> +			}
>  			ntfs_set_lcn_empty_bits(vol, index, 1, 1);

[Severity: Medium]
Does the is_dealloc branch double-count allocated clusters during the
bitmap scan and cause spurious -ENOSPC for concurrent allocations?

In the is_dealloc branch, each allocated cluster is subtracted from
vol->free_clusters inside the loop (which can sleep in
ntfs_read_metadata_folio()), while vol->dirty_clusters is not decremented
until ntfs_release_dirty_clusters(vol, rl->length) runs after the scan.
Because non-delalloc callers now check free_clusters - dirty_clusters in
ntfs_reserve_clusters() before taking vol->lcnbmp_lock, they observe the
depressed count immediately:

CPU0 (writeback, is_dealloc=3Dtrue)   CPU1 (fallocate)
/* free=3D32, dirty=3D16 (16 avail) */
down_write(&vol->lcnbmp_lock)
  loop 16x:
    ntfs_dec_free_clusters(vol, 1)
  /* free=3D16, dirty=3D16 (0 avail) */
                                    ntfs_reserve_clusters(vol, 1, ...)
                                      avail =3D 16 - 16 <=3D 0  <-- -ENOSPC
  ntfs_release_dirty_clusters(16)
up_write(&vol->lcnbmp_lock)

Once ntfs_write_cb() reserves its clusters, using
ntfs_take_reserved_clusters() for is_dealloc as well would avoid this
double-counting window.

[ ... ]

> @@ -801,6 +812,9 @@ switch_to_data1_zone:		search_zone =3D 2;
>  				vol->data1_zone_pos);
> =20
>  out_restore:
> +	/* Release what the bitmap search did not take. */
> +	if (!is_dealloc)
> +		ntfs_release_dirty_clusters(vol, count - taken);
>  	up_write(&vol->lcnbmp_lock);
>  	memalloc_nofs_restore(memalloc_flags);

[Severity: Medium]
Is taking vol->cluster_count_lock on every allocated cluster in the inner
bitmap loop above, plus unconditionally here at out_restore, a scaling
regression for multi-cluster allocations?

In the inner bitmap loop of ntfs_cluster_alloc(), both
ntfs_dec_free_clusters(vol, 1) and ntfs_take_reserved_clusters(vol, 1) now
acquire and release vol->cluster_count_lock once per cluster while holding
vol->lcnbmp_lock and the bitmap folio lock.  For a 1 GiB fallocate() with
4 KiB clusters (262,144 clusters), this bounces the volume-wide spinlock
262,144 times against concurrent buffered writes calling
ntfs_reserve_clusters() and stretches vol->lcnbmp_lock hold times.

In addition, out_restore calls ntfs_release_dirty_clusters(vol, count -
taken) even on the normal success path where count =3D=3D taken, acquiring
vol->cluster_count_lock just to subtract zero.  Because vol->lcnbmp_lock
is held exclusively across the loop and reservations are already in
vol->dirty_clusters, the counter updates could be batched into one lock
acquisition after the loop and the release skipped when count =3D=3D taken.

[ ... ]

> diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
> index ed5c0ccb9cd9f..d9edb7201c34b 100644
> --- a/fs/ntfs/volume.h
> +++ b/fs/ntfs/volume.h

[ ... ]

> @@ -266,14 +269,18 @@ static inline void ntfs_inc_free_clusters(struct nt=
fs_volume *vol, s64 nr)
>  {
>  	if (!NVolFreeClusterKnown(vol))
>  		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> +	spin_lock(&vol->cluster_count_lock);
>  	atomic64_add(nr, &vol->free_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
>  }
> =20
>  static inline void ntfs_dec_free_clusters(struct ntfs_volume *vol, s64 n=
r)
>  {
>  	if (!NVolFreeClusterKnown(vol))
>  		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> +	spin_lock(&vol->cluster_count_lock);
>  	atomic64_sub(nr, &vol->free_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
>  }

[ ... ]

> @@ -300,17 +307,35 @@ static inline void ntfs_set_lcn_empty_bits(struct n=
tfs_volume *vol, unsigned lon
> =20
>  static __always_inline void ntfs_hold_dirty_clusters(struct ntfs_volume =
*vol, s64 nr_clusters)
>  {
> +	spin_lock(&vol->cluster_count_lock);
>  	atomic64_add(nr_clusters, &vol->dirty_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
>  }
> =20
>  static __always_inline void ntfs_release_dirty_clusters(struct ntfs_volu=
me *vol, s64 nr_clusters)
>  {
> +	spin_lock(&vol->cluster_count_lock);
>  	if (atomic64_read(&vol->dirty_clusters) < nr_clusters)
>  		atomic64_set(&vol->dirty_clusters, 0);
>  	else
>  		atomic64_sub(nr_clusters, &vol->dirty_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
>  }
> =20
> -s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_cluste=
rs);
> +/*
> + * Allocate reserved clusters: they stop being free and reserved in one
> + * step, so the free clusters others see do not drop meanwhile.
> + */
> +static inline void ntfs_take_reserved_clusters(struct ntfs_volume *vol,
> +					       s64 nr_clusters)
> +{
> +	spin_lock(&vol->cluster_count_lock);
> +	atomic64_sub(nr_clusters, &vol->free_clusters);
> +	atomic64_sub(nr_clusters, &vol->dirty_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
> +}

[Severity: Medium]
Do these helpers need bus-locked atomic64_add() and atomic64_sub() RMWs
while already holding vol->cluster_count_lock?

Because every writer to free_clusters and dirty_clusters is serialized by
vol->cluster_count_lock, the locked RMWs inside the spinlock are
redundant.  Called per cluster from ntfs_cluster_alloc(), this turns a
single atomic64_sub() per cluster into up to three locked RMWs (524,288
redundant locked atomic64_sub() instructions for a 1 GiB fallocate() with
4 KiB clusters), increasing CPU overhead and vol->lcnbmp_lock hold times.

Using atomic64_set(&v, atomic64_read(&v) +/- nr) under cluster_count_lock
preserves lockless atomic64_read() readers without the extra locked RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D18
