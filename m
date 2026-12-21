Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826269;
	b=BrmkaQ8lwabxTOPjzJ/BzkKOFa/wpLw7AzU1H1XrYBJMOQsracuVWEjbEx5omD3dJNqm
	 4SA6CrmpjL/z8aWq5/5uee1+pLRtKKcBs8gVZiKuPvjC6pXMoszUBEM6IhN54wOST317s
	 2k97HglBPQmfiWwpFq8H9F3DNAYDhGaCb2IzrdMHQuTfjwlqqN07ktKuGOwUXcIp8IX4g
	 rZBmdsBonZV1p6XD9RHVJshiZURl32ZujJVWztLrZRHDNFhhv4WPT/qr1l6N4eoZBKoGe
	 ekegkOEoiDoqj9tjrqpQWG0z6ZYvM/0vb7DYB6xapZkpq7kTK1nnxsmsyyWGc651Atg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fiyl0U0jIYGhS799r17uWY23ehRBvsp//gKXcTgpe3A=;
	b=iae8h5PzN4YVz7f1lWN+hPwFsXwda9c4Aricd3xwSBZtGqCLb8CFLLVmHsqWCHPcTuOz
	 8T28YwC70p8FJHHtif/N422XO/SvvgCpIn/Ghc4mUXgPyY8lz44muORg2E1wSeddhQLRK
	 10G0qWPUIH0Au5TAitVgeSj7vdAH1AF8HYMD8PDnEl0xeBuXjFXxPjehMhJAy35XOn8dY
	 KyQhGd29EhCbZxtPlI3uUpHilezx/BkwMWd1fRCUz91lElAfjjRXOeou8xciMjE78bva9
	 8GFQiOrmsv5QnfdrIPeWA3OLerbggPP1B4kb9ejAK7oOIdkLXkSDhoFrukzjVVTEvRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZksp0Sd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DF7606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 04:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZksp0Sd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB0A1F000D9;
	Mon, 21 Dec 2026 04:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797826269;
	bh=Fiyl0U0jIYGhS799r17uWY23ehRBvsp//gKXcTgpe3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OZksp0Sd8H5m1ze9aBdv2SLg1z2OJCToAraJvIYEVrVS3FAwUR3J6EGzQTZDuF1vT
	 Os0LdudMpI67wuLEXABNNnAL6Gt4rHh+Gm/F3YOJQKDSaPdjGo/iXfa5KR1qHici7K
	 GUeqXqFrpCGoRxaRXLV1lAA/yXnuCup5OheUhDqCl9KIcHW4AotQaG5C1UIqotOF3E
	 dE+zWxG2b+zWyfhVXkQWM3+yZ9zV/8Lib+bCC27M2roiZOYSA2Ic3avdo0cMIeuDvm
	 BQgpE7J0myE3ELbQadb2gakXe78VIOMS4d0IHbkfkCkQvnLKSvUh6xWIuO5wN5srUu
	 5EPAsiRY+5cwA==
Message-ID: <sashiko-outbox-280931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221034158.102557-2-zenghongling@kylinos.cn>
References: <20261221034158.102557-1-zenghongling@kylinos.cn>
 <20261221034158.102557-2-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 04:11:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unlocked drain-to-trim gap in
  ntfs_inode_rollback_enlarge()
--

commit 4232c05a99f02de4c35745af2f32b14de778d6be
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute size extension in
ntfs_enlarge_attribute() when the subsequent attribute lookup fails,
deferring non-resident rollbacks until after mrec_lock is released in
ntfs_inode_attr_pwrite().

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426a6..823f4bdc22ec6 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -4117,6 +4155,70 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  	return ret ? ret : written;
>  }
> =20
> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_init_size, s64 old_alloc_size)
> +{

[ ... ]

> +	if (stream) {
> +		truncate_setsize(vi, old_data_size);
> +	} else if (NInoNonResident(ni)) {
> +		/*
> +		 * The trim below frees the clusters without touching the page
> +		 * cache, so wait for the writeback at or past keep first, and
> +		 * leave the attribute extended if that fails.  Dropping the
> +		 * folios is not an alternative: the trim runs under
> +		 * ni->mrec_lock, and writeback locks a folio before taking it.
> +		 */
> +		if (filemap_write_and_wait_range(vi->i_mapping, keep, LLONG_MAX))
> +			return;
> +	}
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size =3D ni->data_size;
> +	current_init_size =3D ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size =3D=3D new_data_size &&
> +	    current_init_size =3D=3D old_init_size) {
> +		/* Free only what the write allocated. */
> +		if (ni->allocated_size > keep)
> +			rollback_err =3D __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);

[Severity: Medium]
Can writeback map and submit a bio for clusters at or past keep in the
unlocked window between filemap_write_and_wait_range() and
mutex_lock(&mrec_ni->mrec_lock)?

CPU0                                CPU1
ntfs_inode_rollback_enlarge()
  filemap_write_and_wait_range(...)
                                    <dirty folio straddling keep>
                                    ntfs_writeback_range()
                                      __ntfs_write_iomap_begin()
                                        mutex_lock(&mrec_ni->mrec_lock)
                                        ntfs_attr_map_cluster()
                                        mutex_unlock(&mrec_ni->mrec_lock)
                                      iomap_add_to_ioend() /* async bio */
  mutex_lock(&mrec_ni->mrec_lock)
  __ntfs_attr_truncate_vfs(ni, ...)
    <-- frees clusters with bio in flight

Because ntfs_write_da_iomap_begin_non_resident() releases
mrec_ni->mrec_lock before iomap_add_to_ioend() queues the async bio,
a folio dirtied after filemap_write_and_wait_range() returns can be
mapped and submitted before rollback acquires mrec_ni->mrec_lock.

If the concurrent write stays within old_init_size (dirtying a folio
straddling a non-page-aligned keep), data_size and initialized_size
remain unchanged, so __ntfs_attr_truncate_vfs() frees those clusters
while the bio is still in flight, risking on-disk corruption.

While most non-stream callers hold base_ni->mrec_lock across
ntfs_inode_attr_pwrite(), ntfs_write_cb() in fs/ntfs/compress.c reaches
it on AT_ATTRIBUTE_LIST via ntfs_attr_update_mapping_pairs_locked() ->
ntfs_attrlist_update_locked() without holding base_ni->mrec_lock.

The commit message also states that a folio dirtied afterwards cannot
be mapped before the runlist is truncated because writeback takes the
same record lock, which does not hold across this unlocked gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221034158.1025=
57-1-zenghongling@kylinos.cn?part=3D1
