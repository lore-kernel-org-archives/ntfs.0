Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900537;
	b=FPJ6QYHCUB0+WT121aZfXOXnnIZbwDFJk3XpSLxZspZn1BSWpMCKe6cb6XoppgpWrGIr
	 z1jPdQxY5LMGbCxm4c6jDjupIve2Ewie2FhmTexTVN6/3NInYdUPCyT3Q2kf6d1UyUoAX
	 OK7kCFx1Uh/HDkn3S+O054BvmbldapK1k8DozsHBA0BF/nd1IlAtVmvWtF3IHMDAGz6Xj
	 c1eIfIJkheha4ptAoBBnJ4ZyVk+uA+/RoBw1Rs71dU4V0V0CEO+dPhYqHZD3fUuCs0FM5
	 pLRiVKCtZKtomGZAkgd53ObUb2bpjZU9dQUVjwOPvX6QZSnfNb5ydTgYSomdAVg/jxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=79VWUS1rBJjSb/2h6u1hD7hT3+6jud8laoYzT14Bdkw=;
	b=MOlDr7VGAQZ8fz40ITfWzn7k/Iu8fVuERTAk5uQMT9eE+TbtpWn+oPPbBeAdz5LhkL72
	 RvveptP5oS7MG/iKa5RqOF86VRBZXmoo+ROkouxiS2h79QbhQV4fmZdqKbq9D6fVjBkR/
	 qCHbITEPAUgWIK8QRJG1QB3j0eQVssGpe9pyDEqC4/UlXWxeu5QhThY6yG4lm5eLMs6+a
	 PBNpGVphrNm6palei0kLaZJlMcvUwgNcTIa+jYYCV8uoKXyP3rlU3yLmZ02TJ5MISTrnL
	 C03utpOiWrosi/CiDQCXIb5QXRqP9g2g2Jb2F4aqFkyuppYJRypkm0XlMdSE2ZA/S8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X35OKblp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12463606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 00:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X35OKblp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910011F000D9;
	Tue, 22 Dec 2026 00:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900536;
	bh=79VWUS1rBJjSb/2h6u1hD7hT3+6jud8laoYzT14Bdkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X35OKblpKJTMlS1rwDnNfUKYmsOMMyguHfVuo2muqj1rk26/JY8q0otVDObXiC0qK
	 TZ8pXKRcrUjNCc2a/xenv9Y+GsfR/EN1gTOqwKKbffCILCcZkzAVwlE9PkzCxFoLLx
	 nZgvsAb+Wa+vlxz2VlrIAZUUp0OfnDwSjcS3CdGhBEkvV/iX3mpCzZTXr63u87uLJ+
	 lWyHNMu/hO8IsIhIQ+XLFEgpdZotov3Yd9NNgi1qCmKfeorCMuMEz0bdyy8EbJWU0h
	 iKFTAUxfkPQvCZ9XwVaGJWx4IdpZQKGIocc45tlDO4UwXKHOhKaq1r6pzE5QNIsLUJ
	 UXc/IiI4nK5KQ==
Message-ID: <sashiko-outbox-283574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/11] ntfs: reserve the clusters of a compression
 block before allocating
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-11-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
 <20261222-b4-ntfs-compress-fix-v6-11-3390e58438d8@proton.me>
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
Date: Tue, 22 Dec 2026 00:48:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: error path double-releases and races on
  vol->dirty_clusters
- [Medium] ntfs: extra vol->lcnbmp_lock round-trip per block in
  ntfs_cb_cluster_alloc()
--

commit fafed3bee0e9d013a3c8ef40443eb0bafba0c662
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: reserve the clusters of a compression block before allocating

This commit reserves all clusters needed for a compression block under
vol->lcnbmp_lock before allocating runs in ntfs_cb_cluster_alloc(), then
draws each allocated run from vol->dirty_clusters.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 95f65810a6d3d..d69d2df4e3115 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1367,13 +1369,26 @@ static struct runlist_element *ntfs_cb_cluster_al=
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
> =20
>  	while (got < count) {
> +		/* This takes the clusters out of the reservation. */
>  		rl =3D ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
> -					DATA_ZONE, false, true, false);
> +					DATA_ZONE, false, true, true);

[Severity: Medium]
Does this add an unnecessary vol->lcnbmp_lock round-trip on every
compression block?

Even on unfragmented volumes where one contiguous run satisfies the
whole block, ntfs_cb_cluster_alloc() now acquires and drops
vol->lcnbmp_lock to bump vol->dirty_clusters, and ntfs_cluster_alloc()
immediately reacquires the same lock to release it.

vol->lcnbmp_lock is volume-global and is held across synchronous $Bitmap
writeback in ntfs_file_fsync() as well as metadata reads, so doubling
exclusive lock acquisitions per block increases contention and stalls on
concurrent workloads.

Allocating under a single vol->lcnbmp_lock hold, or only reserving the
remaining clusters when the first run is short, would avoid the extra
lock round-trip and dirty_clusters traffic on the common contiguous
path.

>  		if (IS_ERR(rl)) {
> +			ntfs_release_dirty_clusters(vol, count - got);

[Severity: Medium]
Can this error path double-release and race on vol->dirty_clusters?

When ntfs_cluster_alloc() fails during the bitmap scan (for example with
-ENOSPC or a folio read error), its out: path zeroes vol->dirty_clusters
before dropping vol->lcnbmp_lock, whereas early failures jump to
out_restore: and leave the counter alone:

fs/ntfs/lcnalloc.c:ntfs_cluster_alloc() {
	...
	atomic64_set(&vol->dirty_clusters, 0);

out_restore:
	up_write(&vol->lcnbmp_lock);

Because both paths return an indistinguishable ERR_PTR(), the
unconditional ntfs_release_dirty_clusters(vol, count - got) here
double-releases after out:, subtracting from or zeroing reservations
taken by other writers once vol->lcnbmp_lock is dropped.

The atomic64_set() in ntfs_cluster_alloc() also wipes active
reservations of other concurrent writers across the volume.

In addition, ntfs_release_dirty_clusters() is called here without
vol->lcnbmp_lock, exposing its non-atomic check-then-modify sequence in
fs/ntfs/volume.h:

CPU0                              CPU1
ntfs_cb_cluster_alloc()           ntfs_cb_cluster_alloc()
  ntfs_release_dirty_clusters()
    atomic64_read() < nr_clusters
                                    down_write(&vol->lcnbmp_lock)
                                    ntfs_hold_dirty_clusters()
                                    up_write(&vol->lcnbmp_lock)
    atomic64_set(..., 0)          <-- wipes CPU1's reservation

Two concurrent releasers can also both pass the check and drive
vol->dirty_clusters negative, causing ntfs_available_clusters_count() to
overestimate free clusters and over-commit space.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v6-0-3390e58438d8@proton.me?part=3D11
