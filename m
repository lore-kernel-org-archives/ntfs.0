Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804849;
	b=AjNzpH6BwnehKNqSz3Pa5wx+cJU1+ZdBbykq3fFfllMAytlcAZEm7Coj3XbKCnwKtEXP
	 2UObOfhIi66ZcH9SFs0z1syfugZyYJZjTnpUOSbC6mpH1klxNKIG+Po0Rf01xgmuVE9kR
	 UNq6nc2cyuziweyAZ1c133dRa09E4qbKH0tV9SiaaFok8DalGJAQnve7LuCZJy2meHpRP
	 9aqjlsCXoiLjsngUHql64f6R2On8vlg42xG/3Nlp4vhuBUBTrCWllBn3VWRFPPSZ2kpxs
	 sKBkeY86F+6g59FY+DklnQvEESSY8FDV/K+5p4ZPx7C0ihllZpQUrZy7v3v6VfTD1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NZ86aSMT3R/BOqax56yJH3FS7fGleGJE8itsaO2OjLM=;
	b=2eCN1zS2ZQPokfKsrMhyBS7CzTvT0raFXrXnbmmHBkYRIqvahXkrLENNhOYLoKStiIZw
	 GwgwrixDbZ221unubhFt3yibD0M5Q1+uNW7z04VQGok5oXxRflovoU1ee6XQuANFxmP33
	 OU9DIK1wKRyrGgSRbrpqfp8DTEUyj2JdH+O9v7qDR7T9ZAu5ej12jHA57JwoZ/9rBDEDf
	 WOWECe0Hhdf45ZjLjZkqibzuy4hcHUojjcaAkd4RdbIBD1Ld+3JRfLZhUAhrTmyxNwKn7
	 nm1Dk+wOF3dkNbIsAj0dlA//ZPcBef3Har30kT1oqLixrZWM0le+nAfeZZtMNdoFgRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QadVRJCx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018FF606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 12:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QadVRJCx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B551F000C4;
	Fri,  1 Jan 2027 12:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798804848;
	bh=NZ86aSMT3R/BOqax56yJH3FS7fGleGJE8itsaO2OjLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QadVRJCxZUmJqYJe5MV7vAxU8+oOx9YFI9jr8j8mN0CIkLS7+zH1kMmNTLB9AeMTk
	 Y0p7s1UVKTyJKKnQ/pXx4dDj3QfVqNHXil49hAqVPSkxYYCFA3+hgavAykJgy8+4Lv
	 jpZ2pwNnlAvOd8iLDvk05WCLUXImkIXUAl03vOEbpsfd+x9P2TjHfUePcqwyAOPMmi
	 /OrquD7bstiWSGHotDvnJ7QVYZMcEJG8NP4eek4G7T6/ygcH9IJBrpKh3d1rXefIbT
	 bUDTDiit1ZVrXZh8mlIBhkOBvBYZvvAR4E95JBiAgteYSr8BG3GyIn3Cg1Mdj2pub0
	 xRufxMhjawTFA==
Message-ID: <sashiko-outbox-294693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/10] ntfs: keep space for MFT growth during delayed
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101103427.3388463-6-baolin.liu@linux.dev>
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
 <20270101103427.3388463-6-baolin.liu@linux.dev>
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
Date: Fri, 01 Jan 2027 12:00:48 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ntfs: ntfs_attr_map_cluster() hardcodes is_dealloc=3Dtrue
  bypassing reserve
- [High] ntfs: ntfs_write_cb() hardcodes is_dealloc=3Dtrue bypassing
  metadata reserve
- [Medium] ntfs: fallocate() on sparse holes bypasses metadata reserve
  check
- [Medium] ntfs: unlocked TOCTOU check in ntfs_check_allocate_range()
  bypasses reserve
- [Medium] ntfs: ntfs_expand_for_write() rejects small resident writes
  to empty files
- [Medium] ntfs: ntfs_resident_attr_resize() zero-length guard skips
  large resizes
- [Medium] ntfs: ntfs_expand_for_write() checks free clusters for small
  resident writes
--

commit b7bc7b0010d1c893c047c6a80d2dad55d925b35a
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: keep space for MFT growth during delayed allocation

This commit reserves up to 2% of the volume (capped at 4096 clusters) for
MFT and attribute list growth during delayed allocation writeback, excluding
this reserve from new data allocations, delayed allocation reservations, and
statfs f_bavail.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 154373945b8c9..d36ca343a6e1a 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5133,9 +5141,35 @@ static int ntfs_resident_attr_resize(struct ntfs_i=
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
> +	 * of its own, as the conversion does for any other value.  Writes to
> +	 * an empty file that make it non-resident are checked in
> +	 * ntfs_expand_for_write() instead.
> +	 */
> +	if (newsize < vol->mft_record_size &&
> +	    !le32_to_cpu(ctx->attr->data.resident.value_length) &&
> +	    !ntfs_attr_can_be_non_resident(vol, attr_ni->type) &&
> +	    attr_ni->type !=3D AT_ATTRIBUTE_LIST) {
> +		s64 clusters =3D DIV_ROUND_UP_ULL(newsize, vol->cluster_size);
> +
> +		if (ntfs_available_clusters_count(vol, clusters) !=3D clusters) {
> +			err =3D -ENOSPC;
> +			goto put_err_out;
> +		}
> +	}

[Severity: Medium]
Can resizes with newsize >=3D vol->mft_record_size bypass this zero-length
guard and grow the MFT out of vol->mft_reserved_clusters?

Non-write paths such as ftruncate() (ntfs_setattr_size() ->
__ntfs_attr_truncate_vfs()) and named-stream or EA writes
(ntfs_enlarge_attribute()) reach ntfs_resident_attr_resize() directly
without going through ntfs_expand_for_write().  When resizing a zero-length
resident attribute in a full base MFT record to at least mft_record_size,
__ntfs_attr_make_non_resident() skips ntfs_cluster_alloc() (leaving
volume_full false) and fails on ntfs_attr_record_resize() with -ENOSPC.
Execution then falls through to ntfs_mft_record_alloc() with a non-NULL
base_ni, allowing MFT growth to consume vol->mft_reserved_clusters.

Checking for at least one available cluster whenever value_length is zero,
regardless of newsize, would close this path.

[ ... ]

> @@ -5624,8 +5670,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s6=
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
Should is_dealloc here be lcn =3D=3D LCN_DELALLOC instead of hardcoded true?

O_DIRECT writes and shared mmap page_mkwrite faults reach
ntfs_attr_map_cluster() with skip_holes =3D=3D false on unreserved LCN_HOLE
runs.  Because ntfs_cluster_alloc() only enforces vol->mft_reserved_clusters
and vol->dirty_clusters when !is_dealloc, hardcoding true lets those data
allocations drain the metadata reserve and consume clusters reserved for
delayed writes.  On success, ntfs_cluster_alloc() also calls
ntfs_release_dirty_clusters(), decrementing other files' delayed-allocation
reservations so already-acknowledged buffered writes can fail with -ENOSPC
during writeback.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index a947b25ece955..3999da7d29742 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -889,6 +889,18 @@ static int ntfs_expand_for_write(struct ntfs_inode *=
ni, loff_t end)
>  	if (end <=3D ni->data_size)
>  		return 0;
> =20
> +	/*
> +	 * The first write into an empty file makes its resident attribute
> +	 * non-resident, which needs no cluster for the value.  When the base
> +	 * MFT record has no room for the non-resident header, that grows the
> +	 * MFT out of the metadata reserve, and the write then fails for the
> +	 * clusters of its data anyway when the volume is full.  Fail here,
> +	 * before anything grows.
> +	 */
> +	if (!NInoNonResident(ni) && !ni->data_size &&
> +	    ntfs_available_clusters_count(vol, 1) !=3D 1)
> +		return -ENOSPC;
> +
>  	if (NInoCompressed(ni)) {
>  		if (end > ni->allocated_size)
>  			prealloc_size =3D round_up(end,

[Severity: Medium]
Does this reject small writes to an empty resident file that fit inline in
the MFT record?

When end < vol->mft_record_size, ntfs_resident_attr_resize() attempts
ntfs_resident_attr_value_resize() first and keeps the data resident without
allocating any cluster or growing the MFT.  Failing unconditionally here is
a regression whenever f_bavail reaches zero, even though the write needs no
clusters and ntfs_resident_attr_resize() already enforces cluster
availability if the attribute does not fit in the MFT record.

[Severity: Medium]
Does calling ntfs_available_clusters_count() unconditionally here also stall
every first small resident write after mount?

ntfs_file_write_iter() calls ntfs_expand_for_write() while holding
inode_lock(vi) and filemap_invalidate_lock(vi->i_mapping).  While
vol->precalc_work is still scanning $Bitmap, ntfs_available_clusters_count()
blocks in wait_event(vol->free_waitq, NVolFreeClusterKnown(vol)), stalling
small resident writes that would otherwise stay inline and adding global
vol->free_clusters and vol->dirty_clusters atomic reads to every first write
of an empty file thereafter.

[ ... ]

> @@ -1543,7 +1555,8 @@ static int ntfs_check_allocate_range(struct ntfs_in=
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
Does fallocate() on a sparse hole below ni->allocated_size bypass this
metadata reserve check?

ntfs_check_allocate_range() computes need_space only for clusters beyond
ni->allocated_size, so need_space <=3D 0 when fallocate() targets a hole
created by ftruncate() or FALLOC_FL_PUNCH_HOLE.  ntfs_attr_fallocate() then
allocates clusters for those LCN_HOLE runs via ntfs_attr_map_cluster(),
which passes is_dealloc =3D true to ntfs_cluster_alloc() and drains both
vol->mft_reserved_clusters and vol->dirty_clusters.

[Severity: Medium]
Can concurrent fallocate() calls on separate files race past this unlocked
check and drain vol->mft_reserved_clusters?

ntfs_fallocate() holds only per-inode locks during
ntfs_check_allocate_range(), which reads vol->free_clusters and
vol->dirty_clusters without vol->lcnbmp_lock or reserving space.  Two
concurrent fallocate() calls on different files can both pass the check and
allocate through ntfs_attr_map_cluster(), where is_dealloc =3D true skips
re-checking vol->mft_reserved_clusters and vol->dirty_clusters under
vol->lcnbmp_lock.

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

[Severity: High]
Do writes to non-resident compressed files bypass vol->mft_reserved_clusters
here?

ntfs_file_write_iter() dispatches non-resident compressed writes to
ntfs_compress_write() -> ntfs_write_cb() without going through delayed
allocation or calling ntfs_hold_dirty_clusters(), yet ntfs_write_cb() passes
is_dealloc =3D true:

fs/ntfs/compress.c:ntfs_write_cb() {
    ...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
    ...
}

As a result, compressed file writes skip both vol->mft_reserved_clusters and
vol->dirty_clusters, and ntfs_cluster_alloc() then calls
ntfs_release_dirty_clusters(), erasing delayed-allocation reservations held
by other files so their buffered writes can fail with -ENOSPC during
writeback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101103427.3388=
463-1-baolin.liu@linux.dev?part=3D5
