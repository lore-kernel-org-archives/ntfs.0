Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703785;
	b=RwrlJhBCFgdDJpIZolj6BqZXNPDvQ8r2i4Q3Zh7Rv+lIZSd17wSOe4NJCvXJAJnOPuue
	 pbbDvGgpaD+LXvdkCdQhb9/+dkIQNTJ4ssRNg0ALgK3nR5/IRpp/xemW11YYAUfPIrgqW
	 OjonFmwPvcMUIang9e0KcFMQ/XZTCSxgtmaMqhkpie9rXNWaCQ6uxyqm+pO0iMc/i+pzr
	 Ha3nB5oJ4kTT4losXoaF0fIsNUpje/qlyModB6nZUE15/5G7eMZpjwykjXYrQ6GaLHZsv
	 DSFoitfCj4q7Qm1E4wZWSTC8FaEfzJrw7vAqcUdFqODorw67qXQdvi9KsX2fNR6XBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RRaRJR/7Q9xs1QY7Esf4NT+vSVap/ZB0M4/i2TkxBpY=;
	b=q5sBDR/hNY7+tcSNHFsI7BcFWXvC+eK77/qHMKu+fsdXWOTTdxLXHXStMfwwns+ODg9H
	 1K6sgff6KoKjib7jASo6l8xl0SCxouHMRRLYbQ0vWm5gViqa2q+fkAn1MH1PJ9qGitqsv
	 GgFx0nt6ntTAIbkoPPTjoA4eso4RsVRxgFuuTcyGCfWpmDg8o5TtOvVHfarJHc98MMYYv
	 XTESmtKSh6Z3b9zCkqzTBDr8VzaUnhNnk96ly0R1hIbOGgnSYU6YwEjKyYUArS3lLpCub
	 Ga6imza30vdIyXiQtOL+Ui+9VykiAo6uZuwV4+X1FtKJrPk20UEfNL7g/EoDWJ4Myig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4si86u0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EF8606A32D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4si86u0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB661F0092B;
	Tue,  8 Dec 2026 04:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703784;
	bh=RRaRJR/7Q9xs1QY7Esf4NT+vSVap/ZB0M4/i2TkxBpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W4si86u0safv5pcQ+3+e7DsHJ3B+RAprHaLN8lhWequxYtQi4D7mhsxVFUjNEcPzU
	 v2aaMB5D70G67xoRvkSn9eRTkX3p2rs7W/VC61eQB6jV+UFvFBZdiJtPXCQfpe/b0Q
	 fMcD8ZIg7pOVutYI3n85nK7ianL/CxMLCv5OvnoTucqlzaqEOTEOGbCYUMup+q3tzi
	 zWMacoYkB9RiaYgBKiN/5WFB2pEsMhTPWfCxaSiriwalLZdU2Ssm336l3f3yyHGHwJ
	 ldp/gnlFnt58lGqRWY7G/4CnVj0B9VuFZyYUtyNUtHwMO4i1rsrNu2EGM8i/BOubrd
	 1CH6eZq/DxTkQ==
Message-ID: <sashiko-outbox-255726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/16] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-13-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-13-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 04:23:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock over I/O
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite()
--

commit 142b1bf8bdc494ad031a9ca76a78febc33e0d839
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This patch adds a zero_new parameter to ntfs_attr_map_cluster() so that
partial-cluster page_mkwrite() hole allocations zero their newly allocated
clusters on disk before merging them into the runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 1eebf467b202e..07b70290b8456 100644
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
Is it acceptable to run synchronous block-device zeroout I/O while holding
both mrec_ni->mrec_lock and write-locked ni->runlist.lock?

ntfs_dio_zero_range() calls blkdev_issue_zeroout() and sleeps until storage
completes.  Because ntfs_read_iomap_begin_non_resident() takes
ni->runlist.lock, every partial-cluster hole write fault stalls concurrent
reads on unrelated offsets and serializes other faults on the inode.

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
>  	down_write(&ni->runlist.lock);
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
> +			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);

[Severity: Medium]
Does checking (offset | length) & vol->cluster_size_mask trigger unnecessary
synchronous zeroout on unaligned-EOF write faults?

iomap_page_mkwrite() clamps length to offset_in_folio(folio, i_size) on an
EOF folio, so zero_new becomes true whenever i_size is not cluster-aligned.
Even when vol->cluster_size <=3D PAGE_SIZE (including default 4 KiB cluster=
s),
this synchronously zeroes all allocated clusters under both locks.

The locked faulting folio already covers all bytes up to i_size,
iomap_writeback_handle_eof() zeroes the post-EOF tail in memory, and
ntfs_read_iomap_begin_non_resident() maps sectors past ni->initialized_size
as IOMAP_UNWRITTEN, so those clusters are double-written unnecessarily.

When vol->cluster_size < PAGE_SIZE, this also zeroes full leading clusters
below i_size.  Should zero_new only be set when vol->cluster_size > PAGE_SI=
ZE
(or when part of an allocated cluster below ni->initialized_size falls
outside the faulting folio)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D13
