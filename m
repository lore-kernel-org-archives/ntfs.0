Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128025;
	b=ivClvKJVlaLbohKwk+7K6GTgrpMi563ALpcq8/CVBkTzQoR46ssI1GfBzXf7PypuZfCR
	 0it3s49h8LrswiuTB8JSyGzlgVejMUeZpbUEK1bpO5H2kYhoEh9e9tu2eKNkfJ8XjLy44
	 rF9z2emLcxdHxhIHJYF21uv3fVGBnKv6sDhIQxd0u5IT8yi3Xly7rU0E6jAPm2ClbY0Ap
	 tAKhZzArVcvkr6hrHZX/xadlpl1HeORVPS0G8rk23Tg+HZLx+zb7Nwbx3oQ1gWQorvstR
	 mGCrmUn1Hvf1yDgORnos+x9SchAwcLhUbGD8ea+tu5iEXELSzueKE/+6omOE/HVDQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tTivy3XPhppMRiT5Ssxgl1Qf6wk0SOSDfOJyCWTydZk=;
	b=GeIJGQbQivGSOLxl5kPtPMvIj/vq3ObmufmHbLEGJdGWhGJ1T3+LRN8oll82N1C07N7C
	 V9YmoFT9ZBcrK9QMwUJ1Ty4bDltLvM+0f7iKp4aIBlMOfE5OuEVRU/0H8VcSA8KnYQ0Uu
	 S225b2OorxdAIeFX9Li55qdrmWk+Df68M/DtNPsfIit5s+UNuIEXYb6Jlr/ncFq9FtD0W
	 ajO2Iwe5pexUkI5S9FsI4SPpWYRTR7j9sDnginF5Mxkn9HIZ0vGFWVIHnt18Bi1qKqDXM
	 cJOFtywq4Isax65fFxBqLyIFabRLYcmFFxy3aRQZjDhh5ZVVaVIKY/fV+9Ja4HOl5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNy1Kzni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA02606A31F
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNy1Kzni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AB81F000D9;
	Thu, 24 Dec 2026 16:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128024;
	bh=tTivy3XPhppMRiT5Ssxgl1Qf6wk0SOSDfOJyCWTydZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mNy1KzniEf4U4w32v8xFMbnvnoxw4GL9VQ+YUqYBYVmTg9kcUpv8xWykn/AgTQGO/
	 rV0ujKlowPLgejnXwMV0HuUbBDBvlxLsNMAByAV1J5oQZp5jgZCgIRCcqQ5lKCP2yE
	 IisixRuHRR236LwwH+CxzYlMytsTsaNZj2keErwToP/AvlduSOjnaad1kT3G6/3mPM
	 MKxYPTvIRP0U9QTa31EnGp+lkJiGxMMf3Bh86ZMbNTf8kXDCe5PpM/U8EXeE+S0HZl
	 a4v4xr2C2Zn3W3YVNtvQakFPcOvStmMsBtDemfWaq09hwE1eYa9ZzSpm2+sBD3xI6x
	 htyFqXUh7sNnA==
Message-ID: <sashiko-outbox-287487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: report physical address of resident extents in
 fiemap
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224151752.665884-1-baolin.liu@linux.dev>
References: <20261224151752.665884-1-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 16:00:24 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: resident fiemap omits FIEMAP_EXTENT_ENCODED for
  MST-fixed MFT data
- [Medium] ntfs: fiemap reports contiguous physical extent across
  fragmented MFT clusters
- [Medium] ntfs: global MFT runlist lock and linear scan on SEEK_HOLE
  and SEEK_DATA
- [Low] ntfs: ntfs_read_iomap_begin_resident() ignores negative LCN
  lookup errors
--

commit 66987256d44e4cfae487b884e14f934b1074cce0
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: report physical address of resident extents in fiemap

This commit updates ntfs_read_iomap_begin_resident() to compute the
on-disk byte offset of resident attribute data from the $MFT runlist
when IOMAP_REPORT is set, and sets iomap->addr to IOMAP_NULL_ADDR
otherwise.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 5a1a51e1c795a..443aed3d8b636 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -132,6 +132,25 @@ static int ntfs_read_iomap_begin_resident(struct ino=
de *inode, loff_t offset, lo
>  	iomap->inline_data =3D kattr;
>  	iomap->offset =3D 0;
>  	iomap->length =3D attr_len;
> +	iomap->addr =3D IOMAP_NULL_ADDR;
> +	if (flags & IOMAP_REPORT) {
> +		struct ntfs_volume *vol =3D base_ni->vol;
> +		struct ntfs_inode *mft_ni =3D NTFS_I(vol->mft_ino);
> +		u64 file_ofs =3D ((u64)ctx->ntfs_ino->mft_no <<
> +				vol->mft_record_size_bits) +
> +			       ((u8 *)kattr - (u8 *)ctx->mrec);
> +		s64 vcn =3D ntfs_bytes_to_cluster(vol, file_ofs);
> +		s64 lcn;
> +
> +		down_read(&mft_ni->runlist.lock);
> +		lcn =3D ntfs_attr_vcn_to_lcn_nolock(mft_ni, vcn, false);
> +		up_read(&mft_ni->runlist.lock);

[Severity: Medium]
Does this need to take mft_ni->runlist.lock and walk the $MFT runlist on
SEEK_HOLE and SEEK_DATA?

ntfs_file_llseek() calls iomap_seek_hole() and iomap_seek_data() via
ntfs_seek_iomap_begin(), which sets IOMAP_REPORT even though seek ignores
iomap->addr.  Every seek on a resident file now contends on the global
mft_ni->runlist.lock and linearly scans $MFT in ntfs_rl_vcn_to_lcn().

Since ntfs_seek_iomap_begin() is already a separate entry point from
ntfs_read_iomap_begin(), skipping the $MFT lookup for seek callers would
avoid this regression.

> +		if (lcn >=3D 0) {

[Severity: Low]
Should negative LCN errors from ntfs_attr_vcn_to_lcn_nolock() be
propagated here?

When the lookup fails (for example LCN_ENOMEM or LCN_EIO), err stays 0
and iomap->addr stays IOMAP_NULL_ADDR.  iomap_to_fiemap() then turns
IOMAP_NULL_ADDR on an IOMAP_INLINE extent into fe_physical =3D 0 without
FIEMAP_EXTENT_UNKNOWN, silently reporting the boot sector on error.

> +			iomap->bdev =3D inode->i_sb->s_bdev;
> +			iomap->addr =3D ntfs_cluster_to_bytes(vol, lcn) +
> +				      ntfs_bytes_to_cluster_off(vol, file_ofs);
> +		}
> +	}

[Severity: Medium]
Can fiemap expose raw MFT bytes here without FIEMAP_EXTENT_ENCODED?

pre_write_mst_fixup() replaces the last 2 bytes of each 512-byte sector
in an MFT record on disk with the update sequence number.  Any resident
attribute crossing a sector tail (such as a 512-byte file in a 1024-byte
MFT record) therefore does not have plain file data on disk at fe_physical.

iomap_to_fiemap() never sets FIEMAP_EXTENT_ENCODED for IOMAP_INLINE
extents, so offline readers following Documentation/filesystems/fiemap.rst
and reading the unmounted block device directly will get corrupted bytes.

[Severity: Medium]
What happens when cluster_size < mft_record_size and the MFT record spans
non-contiguous clusters in $MFT?

ntfs_validate_mft_io_geometry() allows 512-byte clusters with 1024-byte
MFT records, and ntfs_get_block_mft_record() handles records split across
two $MFT runs.  Because only the starting vcn is mapped while iomap->length
stays attr_len, a crossing attribute is reported running into lcn + 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224151752.6658=
84-1-baolin.liu@linux.dev?part=3D1
