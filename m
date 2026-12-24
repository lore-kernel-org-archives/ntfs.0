Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131387;
	b=FoN3OBjse4QAsDP+KsZIEDppwevV+w6oyPX7wJYAVJHfare/dv3aHQ5788aJjuBwUw7c
	 11Lmggx1jXnlmXn6+Rmfimyu8XUoLYx59kDKJ33JjttlG+maU8kmNhRk0bIKvjPMkfgl4
	 JDMJTN68SKDs39HxgV5h0HduJOHuZ48T7iPWq4MH77C2b+A21Sw6Lzmp8XljszL6C4yNo
	 898WQQjVljH0eBvwZs8EzTyixS902bNMssS8oaHmUTuTyMj3jZW1t9bJp+cI4arfgyhqT
	 elqi9RpDgqm7TAXPYahUYPGxHQlg6kVcAs8u4FDCFyiJhEb5D0LAbRXFGrnVcdYtqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5CWp9T7e1+edXQBhOXqDTqfQHyls2LTFrgKKiAMyL10=;
	b=OhOqDNR6gik+QTGTE3w54DCU8876MlmIVk6VwTRJsBRsOC4O1/Cooj95sBPhLqYZ56a4
	 RXsPVgbffOhoa0KaVGRUneCBcE6HG/Gbe1A2eOyMJuifakTBnqHalg/mK7ymr0KbthjcE
	 1eWq1JhfW8tG3ZwfOg7w6vfypwyD16PS6d9vPulIquP+NmDgZ615dGBBXIA4c8/cIPeYK
	 ImeSZKfgY8MmgAdTWj/2oLUL+bgeQx92fHPs1Wu4wBN3BR8i5RqmSuKf1JmqH8JOFKM82
	 1zoOVXU1oZ5Rni813sBeFhFkPygXHOQxLjdoHa2hFjSw7j5y7vu5MOxYRKUsbeoRHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXPgVQEa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7866606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXPgVQEa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEA61F000DA;
	Thu, 24 Dec 2026 16:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131387;
	bh=5CWp9T7e1+edXQBhOXqDTqfQHyls2LTFrgKKiAMyL10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GXPgVQEa3j4+FDYbzHMu/ynbqowjUD4/8f/JXVq9HJCyMX5/6ekOGYT45iObkLo+v
	 m1YHwFh5eAVJ2/XWgV68Ab+pwb1AVF8BJVAiCM9oWaa+nWdAp+mvEcFlYDSrVx9KfQ
	 GkDqYVr925B1jhV/zwCRzCpnvsfLFkPZCMbUm+UIJUgXtogutzv5cqMy2oZhWzokr/
	 aie2qA/2yNCaB+1Ztu3T/ggngNuuWxfeqokZj/193PvmqEw/6+R1MEhIFTX4DVrVcp
	 06fFqqlyfL3DCDTzyHm8Nh8lTQWKvU1y/mUP3uQVePCsM06L97K7MNhV05W0gjKr2E
	 hfX4fTDtPushg==
Message-ID: <sashiko-outbox-287536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/10] ntfs: keep space for MFT growth during delayed
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224163956.715504-6-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
 <20261224163956.715504-6-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 16:56:27 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ntfs: ntfs_attr_map_cluster() hardcodes is_dealloc=3Dtrue
  bypassing reserve
- [High] ntfs: ntfs_write_cb() hardcodes is_dealloc=3Dtrue bypassing
  metadata reserve
- [Medium] ntfs: zero-length guard in ntfs_resident_attr_resize()
  bypassed or truncates
- [Medium] ntfs: fallocate() on sparse holes bypasses metadata reserve
  check
- [Medium] ntfs: unlocked TOCTOU space check in ntfs_allocate_range()
  bypasses reserve
- [Medium] ntfs: pre-lock free_clusters read in ntfs_cluster_alloc()
  bypasses reserve
--

commit 4d7e759bd331505759e2ed25829e995478f43061
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: keep space for MFT growth during delayed allocation

This commit reserves up to 2% of the volume (capped at 4096 clusters) for
MFT extent record and attribute list growth during delayed allocation,
excluding it from file data allocations, new-file MFT growth, and statfs
f_bavail.

[ ... ]

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 25c5ee9973e4f..513988a1ae244 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5103,9 +5111,33 @@ static int ntfs_resident_attr_resize(struct ntfs_i=
node *attr_ni, const s64 newsi
>  	}
>  	/* There is not enough space in the mft record to perform the resize. */
> =20
> +	/*
> +	 * A zero-length value needs no cluster to be made non-resident, so
> +	 * the conversion below cannot fail for lack of one.  A new size small
> +	 * enough to stay resident can then end up in a new extent record
> +	 * whenever the base record has no room for the non-resident header,
> +	 * and growing the MFT for that record comes out of the metadata
> +	 * reserve, which belongs to the writes that were acknowledged before
> +	 * the space ran out.  Fail here when such a new size has no clusters
> +	 * of its own, as the conversion does for any other value.
> +	 */
> +	if (newsize < vol->mft_record_size &&
> +	    !le32_to_cpu(ctx->attr->data.resident.value_length) &&
> +	    !ntfs_attr_can_be_non_resident(vol, attr_ni->type) &&
> +	    attr_ni->type !=3D AT_ATTRIBUTE_LIST) {
> +		s64 clusters =3D ntfs_bytes_to_cluster(vol, newsize);
> +
> +		if (ntfs_available_clusters_count(vol, clusters) !=3D clusters) {
> +			err =3D -ENOSPC;
> +			goto put_err_out;
> +		}
> +	}

[Severity: Medium]
Can a zero-length resident attribute still bypass this guard and grow the M=
FT
out of vol->mft_reserved_clusters when newsize >=3D vol->mft_record_size?

When a 0-byte resident attribute in a full base MFT record is resized to
newsize >=3D vol->mft_record_size on a full volume, this check is skipped.
__ntfs_attr_make_non_resident() then skips ntfs_cluster_alloc() because
data_size is 0, fails in ntfs_attr_record_resize() with -ENOSPC while leavi=
ng
volume_full false, and execution falls through to ntfs_mft_record_alloc()
with base_ni !=3D NULL, which draws from the metadata reserve.

In addition, ntfs_bytes_to_cluster(vol, newsize) truncates downward instead
of rounding up.  On volumes with vol->cluster_size < vol->mft_record_size,
a non-cluster-aligned newsize undercounts clusters by one and allows the sa=
me
fallthrough when only that truncated count remains.  Dropping the
newsize < vol->mft_record_size restriction and rounding up to whole clusters
(for example with DIV_ROUND_UP_ULL(newsize, vol->cluster_size)) would cover
both cases.

[ ... ]

> @@ -5594,8 +5638,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s6=
4 vcn_start, s64 *lcn_start,
>  		}
>  	}
> =20
> -	rlc =3D ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZON=
E,
> -			false, true, true);
> +	rlc =3D ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from,
> +				 ntfs_attr_alloc_zone(ni), false, true, true);
>  	if (IS_ERR(rlc)) {
>  		err =3D PTR_ERR(rlc);
>  		goto out;

[Severity: High]
Does passing is_dealloc as hardcoded true here allow LCN_HOLE allocations to
bypass vol->mft_reserved_clusters and drain other files' delayed-allocation
reservations?

Non-delalloc write paths such as O_DIRECT writes call ntfs_attr_map_cluster=
()
with skip_holes =3D false on LCN_HOLE runs that hold no dirty_clusters
reservation.  Because is_dealloc is true, ntfs_cluster_alloc() skips both t=
he
vol->dirty_clusters and vol->mft_reserved_clusters checks, and on success
calls ntfs_release_dirty_clusters(vol, rl->length), draining reservations f=
or
already-acknowledged buffered writes so later writeback can fail with -ENOS=
PC.
Passing lcn =3D=3D LCN_DELALLOC for is_dealloc would restrict the bypass to
genuine delayed-allocation conversions.

[ ... ]

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 0e168ed348be4..b40eccd1aef13 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1508,7 +1508,8 @@ static int ntfs_allocate_range(struct ntfs_inode *n=
i, int mode, loff_t offset,
>  		need_space =3D end_vcn - start_vcn;
>  	if (need_space > 0 &&
>  	    need_space > (atomic64_read(&vol->free_clusters) -
> -			  atomic64_read(&vol->dirty_clusters))) {
> +			  atomic64_read(&vol->dirty_clusters) -
> +			  vol->mft_reserved_clusters)) {
>  		err =3D -ENOSPC;
>  		goto out;
>  	}

[Severity: Medium]
Can fallocate(2) on sparse holes below ni->allocated_size skip this reserve
check altogether?

need_space is computed only relative to ni->allocated_size, so when a range
covers LCN_HOLE runs below allocated_size (for example after ftruncate(2) or
FALLOC_FL_PUNCH_HOLE), need_space is <=3D 0 and this check does not run.
ntfs_attr_fallocate() then allocates those holes through
ntfs_attr_map_cluster(), which passes is_dealloc =3D true and consumes clus=
ters
from vol->mft_reserved_clusters and vol->dirty_clusters.

[Severity: Medium]
Is this space check racy without holding vol->lcnbmp_lock or reserving
clusters?

ntfs_fallocate() only holds per-inode locks, so two concurrent fallocate(2)
calls on different files (or fallocate(2) racing with writeback) can both
pass this unlocked check and then allocate into vol->mft_reserved_clusters
because ntfs_attr_map_cluster() bypasses the locked check in
ntfs_cluster_alloc().

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index fb2dc765779ff..1e58c13186b0c 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c

[ ... ]

> @@ -223,8 +228,11 @@ struct runlist_element *ntfs_cluster_alloc(struct nt=
fs_volume *vol, const s64 st
> =20
>  	/* Take the lcnbmp lock for writing. */
>  	down_write(&vol->lcnbmp_lock);
> -	if (is_dealloc =3D=3D false)
> +	if (!is_dealloc) {
>  		free_clusters -=3D atomic64_read(&vol->dirty_clusters);
> +		if (zone =3D=3D DATA_ZONE || noreserve)
> +			free_clusters -=3D vol->mft_reserved_clusters;
> +	}
> =20
>  	if (free_clusters < count) {
>  		err =3D -ENOSPC;

[Severity: High]
With vol->mft_reserved_clusters enforced only when !is_dealloc, does
ntfs_write_cb() bypass the metadata reserve on compressed file writes?

fs/ntfs/compress.c:ntfs_write_cb() {
    ...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
    ...
}

ntfs_file_write_iter() dispatches non-resident compressed writes directly to
ntfs_compress_write() -> ntfs_write_cb() without holding a delayed-allocati=
on
reservation.  Because is_dealloc is hardcoded to true, compressed writes can
consume vol->mft_reserved_clusters and also decrement vol->dirty_clusters v=
ia
ntfs_release_dirty_clusters(), causing other files' acknowledged buffered
writes to fail with -ENOSPC during writeback.  Passing false for is_dealloc
in ntfs_write_cb() would enforce both checks.

[Severity: Medium]
Does reading vol->free_clusters before down_write(&vol->lcnbmp_lock) allow
concurrent callers to bypass vol->mft_reserved_clusters?

CPU0                                  CPU1
ntfs_cluster_alloc(..., DATA_ZONE)    ntfs_cluster_alloc(..., DATA_ZONE)
  free =3D read(vol->free_clusters)
                                        free =3D read(vol->free_clusters)
  down_write(&vol->lcnbmp_lock)
  free -=3D vol->mft_reserved_clusters
  /* allocates; free_clusters now
   * equals mft_reserved_clusters */
  up_write(&vol->lcnbmp_lock)
                                        down_write(&vol->lcnbmp_lock)
                                        free -=3D vol->mft_reserved_clusters
                                        /* allocates into reserve */ <--

Because free_clusters is sampled before acquiring vol->lcnbmp_lock, CPU1
applies the reserve subtraction to a stale count and allocates directly from
vol->mft_reserved_clusters.  Reading vol->free_clusters after
down_write(&vol->lcnbmp_lock), as ntfs_mft_bitmap_extend_allocation_nolock()
already does, would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224163956.7155=
04-1-baolin.liu@linux.dev?part=3D5
