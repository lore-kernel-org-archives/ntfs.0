Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028645;
	b=Lg9KjQLDpKBFhdSun8LpAG7crm7bFTqHJnr7ABge3M/FA7BnCd8Xmm+wTCqlrUAkDOQx
	 AmYuqpvMjvNXOua1jU5PqHk9MDIAqmUkAsATMv6dTzvaOrvptWBVW+PvoQKpuC9q358A6
	 k7RNMkusN33BNwkUNDjd0COukM1PFa/Rx4sU4za6LE4CfzrYCYXJi/hqY6SQwHvlhDgFx
	 sqTBlKTYsNiPJ2NjFtgJ+A2Ea6eUIaVIxIRElmI/wTiaokrGj0Vj+Loazwky6zEd9kVPf
	 z3x6opJCWH+Mkfu55cN/7Q2/T97PSPFOIXcPn32PTZAC/viWEWkPu08FGNFbRvMnBtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028645;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cqDSfOnSM/9WLsbDZ041w8BWcuZWd/wA/flYv8MMwd8=;
	b=knsqupc6B7O0zYgLQMcPtK/bVxDDOsL14nAzhr8B3fiKTrsY6xzmfYuKizfft7RSd56N
	 SYX+NGUVFq99xnAbqYWUaTLkKKHFkO2xHc6ajjEst51sFvPlZN79CxuWfKxN72WeHgfRf
	 QwV2Gj6yvS9gbRfwl3e+A1J/Iwo4KzASBrOEJP5/5tbLSqqDQ6ldz4+kx/NedJOQ22wuB
	 ePE5+s+p+FsJ5VGZpnukoTtisWaV4j+Gd/+6PdRQTwCXPM5QDcKuT4BUFIRVbyMD/RQoZ
	 TQa0Z7P21mNSajUksJxMkT3BM07a2Wpc8SpaKnZU5xH7TcqzfO3sknhQKSXopoZqdMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfYU0F3e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA74606A325
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfYU0F3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFADE1F01562;
	Fri, 11 Dec 2026 22:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028644;
	bh=cqDSfOnSM/9WLsbDZ041w8BWcuZWd/wA/flYv8MMwd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DfYU0F3eGahYoCgCMTmUZBvAQw1tzclFb+/qlc/ZojJqm/R5e5SbZuK7nNDLzZJwR
	 tCr+xBpEiH0xCWQadSQtH2dIhP3J75F8Hy07nPJmQmsemGuBeJaImcmpCGCf7fOb/x
	 hFagHp4Tk8N3UPWWFPMyop7KRAgqL3IRrtIl4BOmQCrJiaAKu23Wa9ITwM7NevS9cS
	 ZVg30RXVsfG6owBQrTpTCA1qCw/+nY4KIUVOfNi/JsNFZTzHG/I3O7q0IrgKo2NgwE
	 gxbPceyFj64pgW2SRx5X49P3ZBMM5RTjzwNmIvteSVwpuDe/o7kkNVsIZsQ9wAZBgK
	 Fy3I4A3GK/71A==
Message-ID: <sashiko-outbox-264685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 18/18] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-18-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-18-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:37:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: unreserved ntfs_write_cb() steals and underflows
  dirty_clusters
- [Medium] ntfs: unclamped dirty_clusters subtraction in
  ntfs_take_reserved_clusters()
- [Low] ntfs: delalloc rollback in ntfs_cluster_alloc() double-counts
  clusters
--

commit 4dd9810b449306e7d5c5ea754a069429b7f34fec
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit replaces ntfs_available_clusters_count() with
ntfs_reserve_clusters(), serializing free_clusters and dirty_clusters
updates under a new cluster_count_lock spinlock.  Non-delalloc cluster
allocations now reserve clusters before scanning the bitmap, and both
reserved and delalloc paths update free_clusters and dirty_clusters
together after allocation.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 2fbc24e4c6410..dd873b45cdbb6 100644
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
Does ntfs_write_cb() break this assumption by passing is_dealloc as true
without reserving clusters in vol->dirty_clusters first?

ntfs_file_write_iter() sends writes to compressed non-resident files
through ntfs_compress_write() -> ntfs_write_cb() without entering iomap
delayed allocation or calling ntfs_reserve_clusters(), yet ntfs_write_cb()
allocates with is_dealloc set to true:

fs/ntfs/compress.c:ntfs_write_cb() {
    ...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
    ...
}

Because is_dealloc is true, ntfs_cluster_alloc() skips
ntfs_reserve_clusters(), checks only vol->free_clusters, and on success
calls ntfs_take_delalloc_clusters() to subtract rl->length from
vol->dirty_clusters.  A concurrent compressed write can therefore take
clusters already reserved for buffered writes and erase other writers'
active reservations, allowing later buffered writes to overcommit the
volume and lose data with -ENOSPC at writeback or fsync().

Passing false for is_dealloc in ntfs_write_cb() would make compressed
writes reserve their clusters like other non-delalloc allocations.

[ ... ]

> @@ -782,6 +797,8 @@ switch_to_data1_zone:		search_zone =3D 2;
>  	if (rl) {
>  		int err2;
> =20
> +		if (is_dealloc && taken)
> +			ntfs_dec_free_clusters(vol, taken);
>  		if (err =3D=3D -ENOSPC)
>  			ntfs_debug("Not enough space to complete allocation, err -ENOSPC, fir=
st free lcn 0x%llx, could allocate up to 0x%llx clusters.",
>  					rl[0].lcn, count - clusters);

[Severity: Low]
Does decrementing vol->free_clusters before
ntfs_cluster_free_from_rl_nolock() double-count the taken clusters during
rollback?

When a delalloc allocation fails partway through (such as -EIO or -ENOMEM
reading a later bitmap folio), its LCN_DELALLOC reservation stays in
vol->dirty_clusters.  Lowering vol->free_clusters here counts those taken
clusters as used twice until ntfs_cluster_free_from_rl_nolock() finishes
clearing the bitmap and restores them.

Because ntfs_reserve_clusters() does not hold vol->lcnbmp_lock, concurrent
buffered writes or allocations during rollback see available space reduced
by taken and can fail with spurious -ENOSPC.  Leaving vol->free_clusters
unchanged during rollback, as __ntfs_cluster_free() now does, and only
adjusting it if rollback fails to clear the bitmap would avoid that
window.

[ ... ]

> diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
> index ed5c0ccb9cd9f..ea7750bc56ff6 100644
> --- a/fs/ntfs/volume.h
> +++ b/fs/ntfs/volume.h

[ ... ]

> @@ -300,17 +307,51 @@ static inline void ntfs_set_lcn_empty_bits(struct n=
tfs_volume *vol, unsigned lon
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
Can ntfs_take_reserved_clusters() drive vol->dirty_clusters negative?

Unlike ntfs_release_dirty_clusters() and ntfs_take_delalloc_clusters(),
this helper subtracts from vol->dirty_clusters without clamping at zero.
If an unreserved ntfs_write_cb() call drains vol->dirty_clusters to zero
while a non-delalloc ntfs_cluster_alloc() caller is waiting on
vol->lcnbmp_lock, vol->dirty_clusters underflows:

CPU0 (non-delalloc alloc)         CPU1 (ntfs_write_cb)
ntfs_reserve_clusters(vol, N)
  dirty_clusters =3D N
down_write(&vol->lcnbmp_lock)
  (blocks)
                                  ntfs_cluster_alloc(..., is_dealloc=3Dtrue)
                                    ntfs_take_delalloc_clusters(...)
                                      dirty_clusters =3D 0
(acquires lcnbmp_lock)
ntfs_take_reserved_clusters(vol, N)
  dirty_clusters =3D -N             <-- underflow

While vol->dirty_clusters is negative (between
ntfs_take_reserved_clusters() and out_restore in ntfs_cluster_alloc(), or
persistently if a concurrent ntfs_release_dirty_clusters() races with
ntfs_mft_bitmap_extend_allocation_nolock()), ntfs_reserve_clusters()
computes avail =3D free_clusters - dirty_clusters greater than
free_clusters.  Concurrent buffered writes can then overcommit
non-existent space and fail at writeback or fsync() with -ENOSPC.

Clamping vol->dirty_clusters at zero in ntfs_take_reserved_clusters(),
matching the sibling helpers, would prevent the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D18
