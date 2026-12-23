Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010937;
	b=a4VElo479RZB6q26jNHNvGmIhpucpTlhly6v42Zn0gekdMIcX/myx+yjdgUQBPb8Stwn
	 6xxoYPWBMbwk/rgjMsSsLTNtJKWjW8df9cAg2gMnPa4Fih+JVaz8n/mNqvTApLfZFLF+a
	 /WKqxe9G6x+nsTRdjVtGa0hCIbwQFIkHnfmQ+wsrjU4Pz6a3+ZrGli3I/lFObsPJppAqD
	 9BsBAS+xdZLSuqzr1avqyhcNW4YQP2yc7I7UmmXJGnTH1cnkQ/MXdcdDdqfFzKjkUNC3q
	 HP8Ca52kHxzfxRtPELttFjUCIviJ/gi+TLbuFbZZ0f4BLFOGneeh5BYi2k5sdvkwlJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SkSCzQqhIfbbGU6OkY6TQlpoEAc5PnQyuZfYznd1BNo=;
	b=uP/79kIpJSz/AZTjQ2WJ7XcxmylEo6ncVTkl50chmZtr1CnKCNMNl5jN9U/e6BR0GeWv
	 8DjftdGJcta0XXU4/tlFbFcrDrkVZjbMsNUPI5gHkO6C3ZlgZkwVsWfiZNwCUZ92JXo64
	 JzmmRPpHVi65hNZvU28ku8ePqvmQAtRs1zqke/zmYJ0YD6t+7fwCDgQp6SO9+ijvW4lq5
	 TWt+nvs6zfqADCnkbqHvztHISSGvHEd+tgNOrwc45ZQNSyUeaBaDyemW5c/TtqMyChjHb
	 ERHmBBeNaNWDPjkHodrjGq0zqVJxp/yZ1KPyb1fs4SSYq2IdoypRKlezqPjgnofedTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ+B4nVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3120C606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ+B4nVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC18F1F000D9;
	Wed, 23 Dec 2026 07:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010937;
	bh=SkSCzQqhIfbbGU6OkY6TQlpoEAc5PnQyuZfYznd1BNo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJ+B4nVJwSHZRaLegNeaw3dcwpisScauZx01Pd0eSPLpQbb4P+eEdFAbELtdDffaL
	 l0E2yzpWQ3AfHD7BGc538flSVfDy03PM4rDFn+e72A/9HuUjIvyeddMJJ/Zv4+zQMh
	 +Bsvi6f1+FVb5k6KfK1amY71/pwm6xsItc9OktYIbw/ikCgpgdBvfK9LYT+kKG/OjS
	 T+lKjgYLAh16glS6a6eF/WcwK5/+9GSuwkYgcfuLPdGQKgqCOiGwCZ/sr4zFk0lzof
	 E19ZU/6JbekgOmxov7JtVf79zF49yG99NXwgkclPf+91gf2ga2CeJKp6E/yauJoOEZ
	 YYj7wjyTYqiYA==
Message-ID: <sashiko-outbox-285728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/10] ntfs: keep space for MFT growth during delayed
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223071424.2567274-6-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
 <20261223071424.2567274-6-baolin.liu@linux.dev>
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
Date: Wed, 23 Dec 2026 07:28:56 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ntfs: ntfs_attr_map_cluster() hardcodes is_dealloc=3Dtrue
  bypassing reserve
- [High] ntfs: ntfs_write_cb() hardcodes is_dealloc=3Dtrue bypassing
  metadata reserve
- [Medium] ntfs: volume_full check breaks AT_ATTRIBUTE_LIST resize and
  error logging
- [Medium] ntfs: zero-length resident resize bypasses volume_full
  reserve guard
- [Medium] ntfs: fallocate() on sparse holes bypasses metadata reserve
- [Medium] ntfs: unlocked TOCTOU check in ntfs_allocate_range() bypasses
  reserve
--

commit 77958a1485cf83b8c44d2c1f4d3e3c203b8c20a6
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: keep space for MFT growth during delayed allocation

This commit reserves up to 2% of the volume (capped at 4096 clusters) for
MFT and attribute list growth, excluding it from new file data allocations,
new-file MFT growth, and statfs f_bavail.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6145d62531e39..b26af2f4f3183 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -2132,9 +2137,11 @@ static int __ntfs_attr_make_non_resident(struct nt=
fs_inode *ni, const u32 data_s
>  		/* Start by allocating clusters to hold the attribute value. */
>  		rl =3D ntfs_cluster_alloc(vol, 0,
>  				ntfs_bytes_to_cluster(vol, new_size),
> -				-1, DATA_ZONE, true, false, false);
> +				-1, ntfs_attr_alloc_zone(ni), true, false, false);
>  		if (IS_ERR(rl)) {
>  			err =3D PTR_ERR(rl);
> +			if (volume_full)
> +				*volume_full =3D true;
>  			ntfs_debug("Failed to allocate cluster%s, error code %i.",
>  					str_plural(ntfs_bytes_to_cluster(vol, new_size)),
>  					err);

[Severity: Medium]
Can a zero-length resident attribute bypass the volume_full guard here?

When a 0-byte resident attribute (such as an empty $DATA attribute or named
stream) is resized in a full base MFT record, data_size is 0 so new_size is=
 0
and the cluster allocation block is skipped, leaving *volume_full false.
ntfs_attr_record_resize() then fails with -ENOSPC because the non-resident
header is larger than the 24-byte resident record, so
ntfs_resident_attr_resize() falls through to ntfs_mft_record_alloc() with
base_ni set and grows $MFT out of vol->mft_reserved_clusters.

[ ... ]

> @@ -5120,6 +5130,15 @@ static int ntfs_resident_attr_resize(struct ntfs_i=
node *attr_ni, const s64 newsi
>  		/* Resize non-resident attribute */
>  		return ntfs_non_resident_attr_expand(
>  				attr_ni, newsize, prealloc_size, holes, NULL);
> +	} else if (volume_full) {
> +		/*
> +		 * There is no cluster for the value.  Room elsewhere could
> +		 * only keep the attribute resident in a new extent record,
> +		 * and growing the MFT for that record would come out of the
> +		 * metadata reserve, which belongs to the writes that were
> +		 * acknowledged before the space ran out.
> +		 */
> +		goto put_err_out;
>  	} else if (err !=3D -ENOSPC && err !=3D -EPERM) {
>  		ntfs_error(sb, "Failed to make attribute non-resident");
>  		goto put_err_out;

[Severity: Medium]
Does this unconditional volume_full exit break resident AT_ATTRIBUTE_LIST
growth and suppress non-ENOSPC error logging?

For AT_ATTRIBUTE_LIST, which cannot be moved into an extent record, returni=
ng
here skips the fallback that calls ntfs_inode_free_space() to move another
attribute out of the base record into already-attached extents or free MFT
records without allocating clusters, causing avoidable -ENOSPC failures
during writeback.

Also, __ntfs_attr_make_non_resident() sets *volume_full on any
ntfs_cluster_alloc() error rather than only -ENOSPC, so genuine -EIO or
-ENOMEM failures hit this branch before the ntfs_error() below and are no
longer logged.

[ ... ]

> @@ -5587,8 +5607,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s6=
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
Should is_dealloc be (lcn =3D=3D LCN_DELALLOC) instead of hardcoded true he=
re?

Because ntfs_cluster_alloc() enforces vol->mft_reserved_clusters only when
!is_dealloc, passing true here lets non-delalloc LCN_HOLE allocations, such
as O_DIRECT writes via ntfs_write_da_iomap_begin_non_resident(), bypass both
vol->mft_reserved_clusters and vol->dirty_clusters.  On success,
ntfs_cluster_alloc() also calls ntfs_release_dirty_clusters(vol, rl->length=
),
draining unrelated files' delayed-allocation reservations so acknowledged
buffered writes can fail with -ENOSPC at writeback.

[ ... ]

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a041108cecf8..b666c283f6dd2 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1483,7 +1483,8 @@ static int ntfs_allocate_range(struct ntfs_inode *n=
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
Does need_space miss sparse holes below ni->allocated_size?

When fallocate() targets a hole below ni->allocated_size (for example after
ftruncate() or FALLOC_FL_PUNCH_HOLE), need_space is non-positive and this
reserve check is skipped.  ntfs_attr_fallocate() then allocates clusters via
ntfs_attr_map_cluster() with is_dealloc=3Dtrue, draining
vol->mft_reserved_clusters and spuriously decrementing vol->dirty_clusters.

[Severity: Medium]
Can concurrent fallocate() or writeback race with this unlocked check and
consume vol->mft_reserved_clusters?

CPU0 (fallocate)                  CPU1 (writeback)
ntfs_allocate_range()
  read free_clusters (5000)
                                  ntfs_cluster_alloc(..., is_dealloc=3Dtrue)
                                    down_write(&vol->lcnbmp_lock)
                                    free_clusters -=3D 900  (4100)
                                    dirty_clusters -=3D 900 (0)
                                    up_write(&vol->lcnbmp_lock)
  read dirty_clusters (0)
  5000 - 0 - 4096 =3D 904 ok        <-- sees 904 instead of 4
  ntfs_attr_fallocate()
    ntfs_attr_map_cluster()       <-- allocates into metadata reserve

ntfs_fallocate() holds only per-inode locks and does not reserve clusters
before ntfs_attr_map_cluster() calls ntfs_cluster_alloc() with
is_dealloc=3Dtrue.  Concurrent fallocate() calls on different files can
similarly both pass this check and exhaust the reserve.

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
Does gating vol->mft_reserved_clusters on !is_dealloc allow compressed file
writes to bypass the metadata reserve?

fs/ntfs/compress.c:ntfs_write_cb() {
	...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
	...
}

ntfs_file_write_iter() dispatches compressed writes synchronously to
ntfs_compress_write() -> ntfs_write_cb() without holding a delayed-allocati=
on
reservation.  Because ntfs_write_cb() hardcodes is_dealloc=3Dtrue, compress=
ed
writes bypass both vol->mft_reserved_clusters and vol->dirty_clusters and
spuriously call ntfs_release_dirty_clusters(), which can cause acknowledged
buffered writes on other files to fail with -ENOSPC at writeback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223071424.2567=
274-1-baolin.liu@linux.dev?part=3D5
