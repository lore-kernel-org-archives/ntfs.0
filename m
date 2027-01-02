Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896616;
	b=K+221CdnVAjkN8ZDslqGehwqcT4LSh2q5Gbl0DLIYRoV5yvPgIVr9q7pJHQ7Az38SjE0
	 RaYmQj/0d5WtrfTdgbON2rJhr9MiiiB0KRed1y+vvKlNNK5hoBerHMiNpM06yvRWqjG5z
	 T8ym+3bbGv0kxr9CERibCfZCrnia4+BabD6wdgWjca2jdUb71tk4Zfq2eGzQ4kZn7JvG+
	 FLPdFJ6aIuU/6CjUTCkrplWWmcWDFqimQaPq+zyVVjnnSZ0UjSVS5BKT+HtpOiIkamt3e
	 z+d82V0cnCmC3dCztluZ8SPjt+CpTaslyZdpdtROGPumHPS9wPTXHDs0TwbhrgvHw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8nWv/HmbpzUT3ycet3UPVMuii9MSMNUreMQFS2lR/tI=;
	b=S1VJIR+Ke/Yiev/vbif/tMxKCHbM0y0eJruo3Hp2Sf5oa6lt/nE8Sj6ZAu6tQItGekAz
	 9aGNhtKPLRqBdSFLqqru9PKJx+a+vMmY9QqN7oyGTu3M/3XJAe3hr7t4vDdHBpPkNihQE
	 614/Kyr9dTMQRYAP2YFJAc7zwCnbp9tdgDwspvk1MS7SOOnzr+K2f6PmCPBSCL2KyII4s
	 Sm1nuzIChzGIixA+uk9UIdqfIl4GUOE6bx7ItOxTJ6BvuLzgY8gkgCJhcO+wWryOliCRo
	 HO1RcamrWzQpASa2cUxUp/fSP8yZA7WZT92ly68Fl2XcevFwYk9r8UzjwsS9GnbyK2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSgiRMeu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD77606A685
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSgiRMeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13FD61F000CA;
	Sat,  2 Jan 2027 13:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896616;
	bh=8nWv/HmbpzUT3ycet3UPVMuii9MSMNUreMQFS2lR/tI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WSgiRMeuIl4iPpFh8/hjCXrjYp3hIIiPIBtzv23APWGIxI+conDKUeL1JGh68hcuT
	 lDRlvt0oVHPuhff14/ymP8s6nEvaDGyeXg0tdRJmlBJxhNCEpwNF39pGSXHYJNLxMB
	 wiGQjhwfeXFD1KeIN4dYqHmuazoSpZhQ3fz6+942cegvEcnIHJDmCOz29h5RETsvAS
	 STmEPwizroIIUPvSMkho9ZHc0Lmi67ia2Eu+OgcFOYK2Ef3x0LW5F8E+GwyGv0LLGp
	 RNjkNmFBGFkvj5A/xD9CQ+SDQEiQMRAXBExtRbw5JMQFHdV6g8Me35ttrGvC3SVcfx
	 EtObLG/MSisUw==
Message-ID: <sashiko-outbox-295459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/9] ntfs: keep space for MFT growth during delayed
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102131350.4075350-5-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
 <20270102131350.4075350-5-baolin.liu@linux.dev>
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
Date: Sat, 02 Jan 2027 13:30:14 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: ntfs_attr_map_cluster() hardcodes is_dealloc=3Dtrue
  bypassing reserve
- [Medium] ntfs: premature empty-attr check in
  ntfs_resident_attr_resize()
- [Medium] ntfs: fallocate() on sparse holes bypasses metadata reserve
  check
- [Medium] ntfs: unlocked check in ntfs_check_allocate_range() bypasses
  reserve
- [Low] ntfs: TOCTOU race in ntfs_resident_attr_resize() empty-attribute
  check
--

commit c2b45783fc1e245e8bcd9020877012614970b281
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: keep space for MFT growth during delayed allocation

This patch reserves 2% of the volume (capped at 4096 clusters) for MFT
and attribute list growth during delayed allocation writeback, excluding
that reserve from new file data allocations and statfs f_bavail.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 9f3f6e3519945..dcada9deceadb 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5140,9 +5148,34 @@ static int ntfs_resident_attr_resize(struct ntfs_i=
node *attr_ni, const s64 newsi
>  	}
>  	/* There is not enough space in the mft record to perform the resize. */
> =20
> +	/*
> +	 * A zero-length value needs no cluster to be made non-resident, so
> +	 * the conversion below cannot fail for lack of one.  When the base
> +	 * record has no room for the non-resident header, the attribute ends
> +	 * up in a new extent record instead, and growing the MFT for that
> +	 * record comes out of the metadata reserve, which belongs to the
> +	 * writes that were acknowledged before the space ran out.  Fail here
> +	 * when no cluster is free for the value: the clusters of the new
> +	 * size while it is small enough to stay resident, and one otherwise,
> +	 * as a file of any size can be sparse.
> +	 */
> +	if (!le32_to_cpu(ctx->attr->data.resident.value_length) &&
> +	    !ntfs_attr_can_be_non_resident(vol, attr_ni->type) &&
> +	    attr_ni->type !=3D AT_ATTRIBUTE_LIST) {
> +		s64 clusters =3D newsize < vol->mft_record_size ?
> +			DIV_ROUND_UP_ULL(newsize, vol->cluster_size) : 1;
> +
> +		if (ntfs_available_clusters_count(vol, clusters) !=3D clusters) {
> +			err =3D -ENOSPC;
> +			goto put_err_out;
> +		}
> +	}
> +
>  	/* Make the attribute non-resident if possible. */
> +	volume_full =3D false;
>  	err =3D __ntfs_attr_make_non_resident(attr_ni,
> -			le32_to_cpu(ctx->attr->data.resident.value_length), true);
> +			le32_to_cpu(ctx->attr->data.resident.value_length), true,
> +			&volume_full);

[Severity: Medium]
Should this empty-attribute check run only if __ntfs_attr_make_non_resident=
()
fails with -ENOSPC rather than before it?

Calling ftruncate() to extend a 0-byte resident file past mft_record_size on
a sparse-enabled NTFS 3+ volume with f_bavail =3D=3D 0 now fails with -ENOS=
PC
here, even when the base MFT record has plenty of room for the non-resident
header and ntfs_non_resident_attr_expand() only adds an LCN_HOLE run with
zero clusters and no extent record.

Also, on volumes where cluster_size < mft_record_size (such as 512-byte
clusters with 1024-byte MFT records), the cluster calculation is
non-monotonic: resizing to 600 bytes requires 2 free clusters while resizing
to 1024 bytes requires only 1.

[Severity: Low]
Can a concurrent allocation race with ntfs_available_clusters_count() here
and let the fallback extent allocation draw from vol->mft_reserved_clusters?

Only base_ni->mrec_lock is held across this check, not vol->lcnbmp_lock, and
no clusters are reserved:

CPU0                              CPU1
ntfs_resident_attr_resize()
  ntfs_available_clusters_count()
  (1 cluster above reserve)
                                  ntfs_cluster_alloc()
                                    takes last non-reserve cluster
  __ntfs_attr_make_non_resident()
    -ENOSPC (base record full)
  ntfs_mft_record_alloc(..., base_ni, ...)
    extends $MFT using reserve    <-- consumes metadata reserve

Because ntfs_mft_record_alloc() receives non-NULL base_ni, it passes
use_reserve =3D true when extending $MFT/$BITMAP or $MFT/$DATA, allowing the
extent record allocation to dip into the metadata reserve after the check
has gone stale.

[ ... ]

> @@ -5635,8 +5680,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s6=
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
Should is_dealloc be (lcn =3D=3D LCN_DELALLOC) instead of true here?

ntfs_attr_map_cluster() reaches this allocation for LCN_HOLE runs whenever
skip_holes is false, such as O_DIRECT writes via
ntfs_dio_iomap_begin() -> ntfs_write_da_iomap_begin_non_resident().  With
is_dealloc hardcoded to true, ntfs_cluster_alloc() skips subtracting both
vol->dirty_clusters and vol->mft_reserved_clusters, letting file data writes
drain the metadata reserve and clusters reserved for delayed allocation.

Worse, on success ntfs_cluster_alloc() calls ntfs_release_dirty_clusters()
for an unreserved hole, reducing vol->dirty_clusters for other files'
delayed writes and causing previously acknowledged buffered writes to fail
with -ENOSPC during writeback.

[ ... ]

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 3f304f3d47de8..a2a5fe1779c8a 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1564,7 +1564,8 @@ static int ntfs_check_allocate_range(struct ntfs_in=
ode *ni, loff_t offset,
>  		need_space =3D end_vcn - start_vcn;
>  	if (need_space > 0 &&
>  	    need_space > (atomic64_read(&vol->free_clusters) -
> -			  atomic64_read(&vol->dirty_clusters)))
> +			  atomic64_read(&vol->dirty_clusters) -
> +			  vol->mft_reserved_clusters))
>  		return -ENOSPC;
>  	return 0;
>  }

[Severity: Medium]
Does ntfs_check_allocate_range() still miss sparse holes below
ni->allocated_size?

When fallocate() fills an LCN_HOLE created by ftruncate() or
FALLOC_FL_PUNCH_HOLE within ni->allocated_size, need_space is <=3D 0 and th=
is
reserve check is skipped.  ntfs_attr_fallocate() then allocates those holes
through ntfs_attr_map_cluster() with is_dealloc =3D true, draining both
vol->mft_reserved_clusters and vol->dirty_clusters so acknowledged buffered
writes can fail with -ENOSPC during writeback.

[Severity: Medium]
Can concurrent fallocate() calls on separate files race past this unlocked
check and consume vol->mft_reserved_clusters?

ntfs_fallocate() holds only per-inode locks, and ntfs_check_allocate_range()
does not hold vol->lcnbmp_lock or reserve the needed clusters.  Two
concurrent fallocate() calls on different files can both pass this check
near ENOSPC and then allocate through ntfs_attr_map_cluster() (where
is_dealloc =3D true skips re-checking under vol->lcnbmp_lock), draining the
metadata reserve and pending delayed-allocation space so writeback of
acknowledged writes fails with -ENOSPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102131350.4075=
350-1-baolin.liu@linux.dev?part=3D4
