Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992414;
	b=eNhn79DvVDeWaqBnnm/2j0EeDVRj1BVVD0j8aBTvzth0fbY19UeLqDH/IjCVM8zCe9QP
	 Oh7DxwuihuWL/EDOPTaw/6rWz28tIBPJVZj9soquni5Jcc+fxEtN7YsW7D7a001QsL07C
	 gLDKKhaHL5itaidKcHGZdYy8CKAydt8f/o+ukmVPmyFGoTMnmV5RzHqQKhiiZaS9Ktlq4
	 syHriNstyY0oxUvzSww5+jbX3mJ1R73rXSE8EXIacxmuBfYz+cxbgoaSkaP0XoiAnDwl2
	 Iuu0+zBGiskSMRRATuvVbC3uDM5NUc1dUoi6iBxcPdWQa01dAAjJn8hFHbNvoULZeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oi+C1vkeV3oMK2SCxt+pDVv0sH/VgRZhLueynPYkz84=;
	b=sJTao2xhprRf+O0FDgVOooHlnmWHu26pYMXRn4Vksnp71ZPAZkvILb9nnlpQC2Y7ZxTc
	 ZLSjP91lkd3w9K2Ny/r5g6NgKGiWyCVrCIz+ArXSK/n3JRmCHKWhRfUi9oMoRS05kCEvr
	 Bqmy92R33YNFAP37mCOzAdxFLbeJ0w4NFexrRRVbefYS32pHkzrtiTovqkgflkWGza7ZJ
	 kp/pxz94csfy+uaXeYrBvGYkVrrXMkKhPfQB2geUPpfa3YJx+oXIU5aUK6pNsRFScRyOd
	 ZmwvqqO0Pw8QugZ41NXvFC1UNvekWpLN47erUjuc71lofszv2SZH1J3VJgxvdu/p1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHxUlRT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F17606A68C
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 12:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHxUlRT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20B5E1F00A04;
	Fri, 11 Dec 2026 12:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992414;
	bh=oi+C1vkeV3oMK2SCxt+pDVv0sH/VgRZhLueynPYkz84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHxUlRT6+4qmFr3HMsGEtu/Ful6wanb/m5ppNZ9DUqRerTq5VTumTv4VRmOlO2jQs
	 9xJ2ym3YvoYaa77xJIYFdK8mXNqjmgXXycM6/mLVya5DfCdX6sTZUl0OvelJ45KNtL
	 vphYn7CFrkWP0mwGMLCzbrd/Xl0wLEKIisxTwpyAT6ioohRuUvkMTktciG1O+8vMyI
	 scwPyACQ+EAPab5fKzzjO21PQUoteJ9SD80jmNQ/oUahW04jP2eUMbNxLnEjRbxZ+m
	 Bex+QJ7inuJWQA6hfAaLTWYLNbq/mEnvWjfows9sHQC2w5cNVYR0crN0bpGrbBNGOu
	 2+fZf4bz3aJiA==
Message-ID: <sashiko-outbox-263390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/18] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-13-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-13-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 12:33:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock over zeroout I/O
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite()
--

commit ad0339d2b94eea7747297368ce39d085cea63b4c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This commit adds a zero_new parameter to ntfs_attr_map_cluster() to zero
newly allocated clusters before merging them into the runlist on
partial-cluster write faults.  It also removes the post-mapping zeroing for
page_mkwrite() from ntfs_write_da_iomap_begin_non_resident().

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 52a63cd9c5f86..d1e1c03d2f30a 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5699,6 +5699,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
64 vcn_start, s64 *lcn_start,
>  	WARN_ON(rlc->vcn !=3D vcn);
>  	lcn =3D rlc->lcn;
>  	clu_count =3D rlc->length;
> +	/*
> +	 * Zero the clusters before the runlist shows them: from then on
> +	 * readers map them, and they must not see what the clusters held
> +	 * before.
> +	 */
> +	if (zero_new) {
> +		err =3D ntfs_dio_zero_range(VFS_I(ni),
> +					  ntfs_cluster_to_bytes(vol, lcn),
> +					  ntfs_cluster_to_bytes(vol, clu_count));
> +		if (err) {
> +			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
> +			if (ntfs_cluster_free_from_rl(vol, rlc)) {
> +				ntfs_error(vol->sb,
> +					   "Failed to free clusters that could not be zeroed.");
> +				NVolSetErrors(vol);
> +			}
> +			kvfree(rlc);
> +			goto out;
> +		}
> +	}

[Severity: Medium]
Does calling ntfs_dio_zero_range() here hold mrec_lock and write-locked
ni->runlist.lock across synchronous disk I/O?

ntfs_dio_zero_range() submits synchronous blkdev_issue_zeroout() I/O.
Because ntfs_read_iomap_begin_non_resident() takes down_write() on
ni->runlist.lock and writeback takes mrec_lock, every partial-cluster
page_mkwrite() hole fill now stalls concurrent reads, write faults, and
writeback on the same inode until the zeroout completes.

Since rlc is already allocated in the bitmap and not yet merged into
ni->runlist, dropping ni->runlist.lock and mrec_lock around
ntfs_dio_zero_range() and re-checking the VCN before merging would avoid
holding inode metadata locks over storage I/O.

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 0855d27758e4c..33e98eca44ac6 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -628,10 +628,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
> =20
>  	update_mp =3D ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLA=
GS_MKWRITE) ||
>  			NInoAttr(ni) || ni->mft_no < FILE_first_user;
> +	/*
> +	 * A write fault into a hole dirties only the faulting folio: the rest
> +	 * of a cluster that the folio does not cover has to be zeroed on disk
> +	 * before other readers can map the cluster.
> +	 */
> +	zero_new =3D ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> +		   (offset | length) & vol->cluster_size_mask;

[Severity: Medium]
Can this trigger unnecessary synchronous zeroout on unaligned-EOF write
faults when vol->cluster_size <=3D PAGE_SIZE?

In iomap_page_mkwrite(), folio_mkwrite_check_truncate() clamps length to
offset_in_folio(folio, i_size) on the EOF folio.  Whenever i_size is not
cluster-aligned, (offset | length) & vol->cluster_size_mask is non-zero,
so ntfs_attr_map_cluster() issues blkdev_issue_zeroout() under mrec_lock
and ni->runlist.lock across all newly allocated clusters.

When vol->cluster_size <=3D PAGE_SIZE, the locked faulting folio already
covers every allocated cluster, iomap_writeback_handle_eof() zeroes the
post-EOF tail in memory, and ntfs_read_iomap_begin_non_resident() clamps
mapped reads at initialized_size.  Zeroing on disk here adds fault latency
and write amplification on default 4 KiB cluster volumes, and when
vol->cluster_size < PAGE_SIZE it also zeroes full interior clusters below
i_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D13
