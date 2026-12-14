Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237101;
	b=uvwwHlLNxXq2OwUPLNUsCUccVeF6h3GBiibzQogTt4yeSiUDLmB6xEXlCrSce0flIFqm
	 tpJjuj8bjTFt72fLWnJyQ9lqhBqcNv8gpE3sspWRBsVC2jqxDHo/YoC7uGMncSiKacYpk
	 FziHGX01cH0ReHkUdGyWqaNax7OpaXaT2w1CkcQYovTu5tY1HAI0mKrRAKFsXtnCsKiFQ
	 SqycCZENn1IAgtH0OMzv/sSxJvtawz5rxdQW0VCcSJyyZzcnkmn8MURJ9U/ibRKzGytP8
	 3LMeN/P+CCm1TR/59k30rH61kvJ0kNT5FlwfsDudAwQ+02wiW0IcRgvc6mdn2KygjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1p50i0CXCJQ8ohZpsV26I415x/3yc0JOEuL7xpOlNSA=;
	b=2T3n9RBMAX2RpcHYHWWadggzKHDTQ4p85CH/vnUqjY3COHwFf0OEIjhLjK+cdwehtpwp
	 B5EM17wKkRSMbX7rkxiqKSYiaZ6LS5TFNaXCdR9CI3P4E0h/fYNhIJrEp2gQj3hpS55CT
	 mF++OE9rwekynQWLvlXKaUCGtgwOJDqxDkomAqYQDxxfnCsKeB8gDdOiyRPvai/SnPX3A
	 K1nb465nVNHmKZH/4fzdiRKL/dd1aghOI/zfZ44TPUn9cLalPji2wkiNIEsdp869DPlu3
	 f9qC2i8NFHccEM9FZ2rbkBdGI+3NAOdr2nRDhD9sRX2PLFYZlxGjN+iGNt72NhQuhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE7djs8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71990606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 08:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE7djs8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311B31F00936;
	Mon, 14 Dec 2026 08:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237101;
	bh=1p50i0CXCJQ8ohZpsV26I415x/3yc0JOEuL7xpOlNSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kE7djs8kZiVHpAJ0llS67WJltMq3OSYr16Xl73OwGyC5rbs9e9qpotUEaycGyQTTf
	 2GlB6R8UpMB6g/CF6hPfGFfhmDpoUW6vy4temI2Xmsv/A2RAEgf2IJZKxhsk64tWLW
	 LzOOU/FTIIKFT+wUqulzZV7vBtNoydAHbTmgYJTvYoblXwdVz4iiKWL7tGWJYxGSbt
	 kSDZzj3D6ZZd4WVeZLDKqXRwaknj50Pt9h9i7v+4EbTINHK/svf1rd2ehl/10ZTf9v
	 6N9fYcyVdfDO1b0QDk5b77DRoM2xsmhAw94JibWBJ8CbAIiXmyL/Xw9mZq2QgCMm0J
	 Dn3oEa+z5EfKA==
Message-ID: <sashiko-outbox-268112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/9] ntfs: keep space for MFT growth during delayed
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214072818.1026045-6-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
 <20261214072818.1026045-6-baolin.liu@linux.dev>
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
Date: Mon, 14 Dec 2026 08:31:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: ntfs_attr_map_cluster() hardcodes is_dealloc=3Dtrue
  bypassing reserve
- [High] ntfs: ntfs_write_cb() hardcodes is_dealloc=3Dtrue bypassing
  metadata reserve
--

commit 071622614679258558aede732b8a00df76050c56
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: keep space for MFT growth during delayed allocation

This commit reserves up to 2% of volume clusters (capped at 4096) for MFT
extent records and attribute-list growth during delayed allocation, excludi=
ng
the reserve from new data allocations and statfs f_bavail.

Link: https://sashiko.dev/#/patchset/20261203040352.1161120-1-liubaolin1213=
8%40163.com

[ ... ]

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 75b86aa0922d4..282db2902cd6d 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5587,8 +5587,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s6=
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
Can passing is_dealloc=3Dtrue unconditionally here bypass
vol->mft_reserved_clusters and corrupt vol->dirty_clusters on LCN_HOLE
allocations?

O_DIRECT writes (ntfs_dio_iomap_begin() ->
ntfs_write_da_iomap_begin_non_resident() -> ntfs_attr_map_cluster()) reach
this call on LCN_HOLE extents without a delayed-allocation reservation.

Because is_dealloc is true, ntfs_cluster_alloc() skips subtracting
vol->mft_reserved_clusters and vol->dirty_clusters, then calls
ntfs_release_dirty_clusters().  File data can consume the metadata reserve
and wipe out other files' reservations, failing writeback with -ENOSPC.

Should this pass lcn =3D=3D LCN_DELALLOC for is_dealloc instead of true?

[ ... ]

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
Does gating the vol->mft_reserved_clusters check on !is_dealloc allow
compressed file writes in ntfs_write_cb() to bypass the metadata reserve?

fs/ntfs/compress.c:ntfs_write_cb() {
	...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
	...
}

Writes via ntfs_file_write_iter() -> ntfs_compress_write() -> ntfs_write_cb=
()
never reserve vol->dirty_clusters.  With is_dealloc=3Dtrue, they consume the
metadata reserve and call ntfs_release_dirty_clusters(), which can cause
pending delayed writes on other files to fail with -ENOSPC at writeback.

Should ntfs_write_cb() pass false for is_dealloc?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072818.1026=
045-1-baolin.liu@linux.dev?part=3D5
