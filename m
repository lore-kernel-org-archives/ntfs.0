Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028395;
	b=yYDfL884K+Zc4bmtAqv5UAmb4MA7+BCjnWdycLgAigY6jfn1z6rsZdfQgKFn74W51/ut
	 hqGVVayCqlVeMwexQeUuRVywPCvc1KmwpjYNOcrqG6G9TtPnfFqI9qlAUAlskiGeNhTxi
	 7wWAqE8WxE4TzoCIwmLw/MzaxrSzlofZo6uCl2zAgs2ygDmhONS5AjxnvbZe/269YBwDd
	 sd2u1xxTck65BxthFyrIk6TFcFYetxYM1GNeL0Z0V7K3k0qdElGKwfoOxthtYDxptxUkF
	 2+Taq0EKe8oVJFRZv0pDo0L0k3PDy+zlWpUor/AFiHNbXJhP4mNxaHDFMQ28cYKxq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K0lBW8seLVjL4juySxDsbTrRQ6XvfQCbh5QX7DydBqc=;
	b=mtPndLX13SjX45w8Iovx/OFtnr8YCjCKt5brL06tBtfD+cIXuwJjwMjHSRa4B/jP6hbr
	 1veO0XNGsfCfen6R29OjiZE62hNUCoqxbrAu763eUmG5lqnhC4fWVcN16mE4pFVQHBCey
	 46MDmQikj6S0Hp6RfyecyExoXbEGBLfbr6SqPCiHGJrsoRIh0XMJoAEun8iZkPDTBYHh4
	 zo0uJ6WllIrFRiIhhHNbGPiEV5TCXw00G8KNvdjfYAhlrGlDprqnK5+GJHBjanm4/MMsl
	 0eRGE2BehSlLVzYzrDVWB/b9nfr1ZM2p4qThGVcY8DFGuHKTY7KxfaHynbVzJGGrGPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ks0nZTF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15078606A336
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ks0nZTF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A061F0156E;
	Fri, 11 Dec 2026 22:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028394;
	bh=K0lBW8seLVjL4juySxDsbTrRQ6XvfQCbh5QX7DydBqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ks0nZTF12OSADSiDVa4y0cb/kWmk4KuYtYGngKc36bu1PnYhgqcs/Us0W27bTzfPg
	 qX3diBfI+qMqX2ds7zUdKCynVJlWe9aqXXesB25lTrr1QcP3EPxOTX5SH4fDohmE+7
	 q8Hiw+Ng4mDyRcu3sa/cjlN61ZbA/Bhf2BhbNtuAZXS0Cs0w2WJzbrW7EGROH/J0Pw
	 Zu4AygjHPXVwVJ++Jxtz3QgfgglzLAWDkIls14LXrICr8K17dtH11QSh+OLqYS4Wg+
	 yZ389UEq8iINY0VF1jdTwsHUGeZabncHJp3ZG8v3t+rxv7rTh0H0aMs0pguBMnEuD5
	 fi0mVhbQA8QBQ==
Message-ID: <sashiko-outbox-264682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/18] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:33:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock over zeroout I/O
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite() faults
--

commit d3ff4e976d2632cdf1efad34324a209e3a530d21
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This commit moves zeroing of newly allocated clusters for partial-cluster
write faults into ntfs_attr_map_cluster() so that the clusters are zeroed
on disk before being merged into the runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6bcb35c52b2c8..60fe4a7d4e80d 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5738,6 +5738,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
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
Does calling ntfs_dio_zero_range() here hold mrec_ni->mrec_lock and
down_write(&ni->runlist.lock) across synchronous disk I/O?

Previously ntfs_dio_zero_range() ran after both locks were dropped.  It
calls blkdev_issue_zeroout() without BLKDEV_ZERO_KILLABLE, sleeping
uninterruptibly in submit_bio_wait() until storage completion.

Because ntfs_read_iomap_begin_non_resident() also takes
down_write(&ni->runlist.lock), concurrent reads, write faults, writeback,
and sibling named-stream operations on the same inode stall for the full
zeroout round-trip.

Since rlc is already allocated in the bitmap and not yet merged into
ni->runlist, could both locks be dropped while zeroing and reacquired
before merging?

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index b89349ae33b7b..9bfb0c1b18235 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -644,10 +644,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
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

On an EOF folio, iomap_page_mkwrite() clamps iter.len to
offset_in_folio(folio, i_size).  When i_size is not cluster-aligned,
(offset | length) & vol->cluster_size_mask is non-zero even on 4 KiB
clusters, issuing blkdev_issue_zeroout() under mrec_lock and runlist.lock.

When vol->cluster_size <=3D PAGE_SIZE, the locked faulting folio already
covers every allocated cluster, iomap_writeback_handle_eof() zeroes the
post-EOF tail in memory, and ntfs_read_iomap_begin_non_resident() clamps
mapped reads at initialized_size.

When vol->cluster_size < PAGE_SIZE, ntfs_attr_map_cluster() also
over-zeroes all leading interior clusters below i_size (repeating per
fragment if fragmented), and zeroes existing LCN_DELALLOC runs whose edges
are already zeroed in the page cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D13
