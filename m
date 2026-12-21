Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848685;
	b=scP2o4lF2LRt959avWdQPLMSXNwBlaqy9W4C6hPMBIDEphLE+Gh/0ycJov3NDg7Sa+7T
	 t14VRoPfP0G8gCcumZ5fPxtN0n+qQVAuCjmRNDwSJbOBbyB+cK1ysFfSpZl7bVnhfkrI8
	 dDkUXGLwjsviIgabYSGyore9gLnEwNv3UgYmzUfbU/v4XpZuhqpsmfjVRvIl1JFvSzpit
	 ip4Oyoklx4pRCu5FAq8c0RqwIWcYmE/MHR3PChOomkIud6tNK19wFoFvwphRFq40v9KRq
	 NeI1dh/XdwATXsmkjYABIXiQfTIoLGhRzU/osrNB65CbsOhypO8FPs/8VFURTLM4Qog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f37nRM1Uf5GsXIkbutw5eiMA+PGm0Yu4yI6f0LVFuyk=;
	b=019o5pHtp25WqiGqRrmambE7SVbad+WLwAagu7/Ah/QeuTgLj4GloIH+i3nJCZfPuh1o
	 eKUAXKLV47i6+Uz8KQLirqz2F71S7W3Lem9/4fT/PJew6MGu0grw+cY6A+HLuycZ8GiQg
	 EddKuAbY8Nd6ZaapUj76zG9AjhsHnGN8NYGgxOWfQ/ovc3Nwnze/7WxOG61vi+pNcrojx
	 brvWCUIJ7o8aCEY1uQVj++6Y4/iUYQzv2VWSTGhR/8xWxqfizh+muZCXa5z4Lhi++ZEjr
	 ROtKRIS+t52lMOZJfPkvI17QGDmtZlN5ynxTMs1V0DpRp2frBoPzJscQv9xGGPASmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNR4y2Rg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B4A606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNR4y2Rg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AFDD1F000D9;
	Mon, 21 Dec 2026 10:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848685;
	bh=f37nRM1Uf5GsXIkbutw5eiMA+PGm0Yu4yI6f0LVFuyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PNR4y2Rguuf7xhB3HAtzsAUhWIVYQA4VZ8RcQcinfrnXkcTM+XGC/A72pGLpLF29D
	 1uKt4VOuIh20XbqkZf9YSK6k6iRT00oiJ4j+aOuzJ51e23RgcFbdWU/j3NmIwWAGJE
	 saOC+uLUl6eI2yxzJg5/gYqsbiMXmOz8SCT4jZStU7UqOVJvXvIiixLEriElpUAW02
	 2FyI79LCPwr4Dax91pzWrOIH8bddEqd/30rgIx7s6Fd+A4qBiiVL2VcEWSL4skP93e
	 J3/LvBuQ2KfOBZxc5OXzydt7zJAQVJeWbHs0nRB8Q1YRTId2/qo2hXQByne0q7CM8U
	 CmTETzvtzNzVA==
Message-ID: <sashiko-outbox-281456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] ntfs: keep space for MFT growth during delayed
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221100654.1774911-6-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
 <20261221100654.1774911-6-baolin.liu@linux.dev>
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
Date: Mon, 21 Dec 2026 10:24:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: ntfs_attr_map_cluster() hardcodes is_dealloc=3Dtrue
  bypassing reserve
- [High] ntfs: ntfs_write_cb() hardcodes is_dealloc=3Dtrue bypassing
  metadata reserve
- [Medium] ntfs: ntfs_resident_attr_resize() conflates ENOSPC and drains
  reserve
--

commit eba25b567410dd9d086eaee60cb50fba4f47e7f1
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: keep space for MFT growth during delayed allocation

This commit reserves up to 2% of the volume (capped at 4096 clusters) for
MFT extent record and attribute list growth, excluding it from new data
allocations, delayed-allocation reservations, and statfs f_bavail.

Link: https://sashiko.dev/#/patchset/20261203040352.1161120-1-liubaolin1213=
8%40163.com

[ ... ]

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6145d62531e39..a0232da10fee1 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -2132,7 +2132,7 @@ static int __ntfs_attr_make_non_resident(struct ntf=
s_inode *ni, const u32 data_s
>  		/* Start by allocating clusters to hold the attribute value. */
>  		rl =3D ntfs_cluster_alloc(vol, 0,
>  				ntfs_bytes_to_cluster(vol, new_size),
> -				-1, DATA_ZONE, true, false, false);
> +				-1, ntfs_attr_alloc_zone(ni), true, false, false);
>  		if (IS_ERR(rl)) {
>  			err =3D PTR_ERR(rl);
>  			ntfs_debug("Failed to allocate cluster%s, error code %i.",

[Severity: Medium]
Can ntfs_resident_attr_resize() misinterpret a DATA_ZONE -ENOSPC from
__ntfs_attr_make_non_resident() as a full MFT record and drain
vol->mft_reserved_clusters?

When extending a non-empty resident regular file at the reserve boundary,
__ntfs_attr_make_non_resident() fails in ntfs_cluster_alloc() with -ENOSPC.
ntfs_resident_attr_resize() ignores -ENOSPC here:

fs/ntfs/attrib.c:ntfs_resident_attr_resize() {
	...
	err =3D __ntfs_attr_make_non_resident(attr_ni,
			le32_to_cpu(ctx->attr->data.resident.value_length), true);
	...
	} else if (err !=3D -ENOSPC && err !=3D -EPERM) {
		ntfs_error(sb, "Failed to make attribute non-resident");
		goto put_err_out;
	}
	...
}

Execution then falls through to ntfs_inode_add_attrlist() and
ntfs_mft_record_alloc() with a non-NULL base_ni, allowing MFT growth to
consume vol->mft_reserved_clusters and even letting resident data growth
below vol->mft_record_size succeed inside the new extent record.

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
Should is_dealloc be (lcn =3D=3D LCN_DELALLOC) instead of hardcoded true?

O_DIRECT writes via ntfs_write_da_iomap_begin_non_resident() and
fallocate() reach ntfs_attr_map_cluster() on unreserved LCN_HOLE runs.
With is_dealloc hardcoded true, ntfs_cluster_alloc() skips the reserve and
dirty_clusters checks and calls ntfs_release_dirty_clusters().

This lets file data exhaust the metadata reserve and drains other files'
delayed-allocation reservations, causing already-acknowledged buffered
writes to fail with -ENOSPC at writeback.

Note also that ntfs_allocate_range() computes need_space only against
ni->allocated_size without vol->lcnbmp_lock, so it skips sparse holes
below allocated_size and races with concurrent writers before calling
ntfs_attr_fallocate().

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
Does gating vol->mft_reserved_clusters on !is_dealloc allow compressed
file writes to bypass the metadata reserve?

ntfs_file_write_iter() dispatches compressed writes synchronously through
ntfs_compress_write() without holding a delayed-allocation reservation,
yet ntfs_write_cb() passes is_dealloc=3Dtrue:

fs/ntfs/compress.c:ntfs_write_cb() {
	...
	rlc =3D ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
			false, true, true);
	...
}

Every compressed write allocation therefore skips the reserve and
dirty_clusters checks and spuriously decrements vol->dirty_clusters via
ntfs_release_dirty_clusters(), which can exhaust the reserve and cause
other files' buffered writes to fail with -ENOSPC at writeback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100654.1774=
911-1-baolin.liu@linux.dev?part=3D5
