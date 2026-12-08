Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758930;
	b=tnqGDY6enM7rznPt8XRovIqVoFk/JwaJsxo411Ob66jg8gmf6RPxvgvhzEz6AWvlHe/R
	 /71MbLVGO8AOsKFdhI8UNFaXC2OWDUNyHNthyV0rN5umWd0Sk8ExTu2xsXAOyORrhjz+v
	 SF/TJ01T99RDJqryC0sCnt6AVlMVK8+CcVwoIsEVHsUb3b+yLQpOPMOl3WX+TX/URz9nD
	 f89viFU+e1CSdQbvohvM8JX+Gd8ATBp8iS3VD+WBlKfP3wR6glh0XECFhni4s3W6K+qUQ
	 wiGKW7w14jobx9ny7daJI/m0ZKpqa0lkIRIAIMqC9h0kakBus6vqFTvnB20GeCTKfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=040+ARvb12V794EAdjU0EIbSkDHtfO4bH/CT6wVjqRE=;
	b=K3lYyExWrxMaXr2FhKgm6RMCNx4GKBG7jsbz5aYffHButaURSF19bIkkIZeH1Z7ZAYf1
	 3l4rX7HPilt2UeFYjPalJlCDt2WF/n0vyQCMzhE0KO8nm+gEq+jYM/RZMLbJwfbSPRtu6
	 ORLWtRQYyxNhEsqBFC3biYQ6lljHRii689sVnHkWRsStsEbAZBZLdNMyazSeuKEdDLN6t
	 4xEVBxRa3w2Nj9br4SehUHPwLPOAsFezZgiAwulqzltUa3uIBC7H/TbzeahvOJIXzDqjQ
	 ZA5/6hUGP626LHPAfW+3EkbVyTqETDFurrNDtPDbE8lDZ+kkf+tQBlaebT80PxVy5ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adnBHMz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B50606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adnBHMz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12C31F00936;
	Tue,  8 Dec 2026 19:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758929;
	bh=040+ARvb12V794EAdjU0EIbSkDHtfO4bH/CT6wVjqRE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=adnBHMz0w2or0LviiTu0PoN9K4NjI2AmsNloND4Kzd4ufD3UgkIZ4YIrQ0RlLvF10
	 WkG9W2EFUIGiCZIlqnsgJDB+1KF/wj/3LmVI8JpegF920dCACNsikaQDyYxk7l2iZM
	 xZ7xK/WnGoSxu7HFuMBHR3Uo8dBNo/DWebYIQcLP5wpzaGKh6YI0SWQp1LfAiwpnlk
	 XJOHOOyc2/dAbnCCLdlhzMAozP8SGfeszcOdmlKeTdhkeFV1B5H1BCieRGkHwUd42l
	 +Mv2OiNXc98yHnZxWfym/1c75PP49dHT+Dzgkjvfr7kuMr+GBH97pxTVx4SjGELNJ8
	 yNoz74mN2Wo7Q==
Message-ID: <sashiko-outbox-257347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/17] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-13-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-13-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:42:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock over I/O
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite()
--

commit 1140887aec57af0960d37fec8f1d0ef148318ccb
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This commit moves cluster zeroing for partial-cluster page_mkwrite()
allocations into ntfs_attr_map_cluster() so newly allocated clusters are
zeroed on disk before being merged into the runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index dc80c1d143717..48bf12b24e6ba 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5669,6 +5669,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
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

[Severity: Medium]
Does calling ntfs_dio_zero_range() here hold mrec_lock and
ni->runlist.lock across synchronous disk I/O?

ntfs_dio_zero_range() submits synchronous blkdev_issue_zeroout() I/O
while the caller holds mrec_ni->mrec_lock and write-locked
ni->runlist.lock.  Because ntfs_read_iomap_begin_non_resident() also
takes ni->runlist.lock exclusively, every concurrent read or
page_mkwrite() fault on the same inode stalls until the zeroout I/O
completes.

Since ntfs_cluster_alloc() has already claimed the clusters in $Bitmap
and rlc is not yet merged into ni->runlist, dropping both locks around
ntfs_dio_zero_range() and re-checking the VCN before merging rlc would
avoid holding inode-wide metadata locks across storage I/O.

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index e6432795aa6ed..5d1ece5b50a57 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -621,10 +621,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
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
Can this zero_new check trigger unnecessary synchronous zeroout on
unaligned-EOF write faults when vol->cluster_size <=3D PAGE_SIZE?

iomap_page_mkwrite() clamps length to offset_in_folio(folio, i_size) via
folio_mkwrite_check_truncate().  When i_size is not cluster-aligned,
length & vol->cluster_size_mask is non-zero even on 4 KiB cluster volumes,
issuing blkdev_issue_zeroout() under mrec_lock and ni->runlist.lock.

When vol->cluster_size <=3D PAGE_SIZE, the faulting folio covers the cluster
up to i_size, iomap_writeback_handle_eof() zeroes the post-EOF tail, and
ntfs_read_iomap_begin_non_resident() maps sectors past initialized_size as
IOMAP_UNWRITTEN.

This causes 2x write amplification on those clusters, and when
vol->cluster_size < PAGE_SIZE it also zeroes full leading clusters below
i_size that the faulting folio already covers completely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D13
