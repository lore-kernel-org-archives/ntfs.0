Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958954;
	b=W8ki3dC2E5k0ubYB23jvjeIo3GAJ4l1hjfsTpeE6LqnlQDyddffy+DWaP1+R8I0C6dHk
	 C3bD17iLVTRG2Sa1J5oTavabnvdU0j7ZihBKSiWiPi5owEURobACsfuDeeaO2uXe2MmHl
	 KZMcRSc8mWWTAt0831QEI0EYBmfVP/KtnpofevCGL1MfyCxuvbDGJ/o5FvXcTIGrvcIoo
	 hQLXZ6k6hrUau45VqMsqt4oJVFn1prWbbWo/w4AjfGz0ZAKdKnRJQ0Yzto+m4GKdj5W46
	 YU3CWyGPOSfZgKIZslUW4UqIoUfSRSMgSZc9gq0TJ4QduhZFFV0n9Xj+Q86oc/cH76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZmuEr5Q+t4K2OfQr1mpHSeB+UjZ24SXK96Ugd1+PUGw=;
	b=A6kJH02sD60RbhhkO0N2LI8BHehvdoY0ZGhHkBOtSSS5zBP21mXeLuzzP6t14PJr5ixd
	 x0G7geX2w6JaorgdFIAAW6OB4J99RMkrs8G7ZToxMyyaOqF8NomANCuQeT76xHz5/I5Ve
	 sz/W/+2S7easGGUtDxyiZW1f6HWMmJouL/AgvXnQK+tlFmQhz0ai/u23eYVzFtBjixyol
	 /Zm71Y3HoooKxul9N0pmNIirENwepLHxHXSutnenLZ7caX1LYdI1jxfkj9BNqnzXt9r8G
	 ShLIYkSliElaX5iF5XYJiGMT/rIFYm6w/CEUmvMxJJaDnQJp5yIqYVINvLlC0MxagLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2ZSS8Oh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C598606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2ZSS8Oh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 206AA1F000E7;
	Tue, 22 Dec 2026 17:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958954;
	bh=ZmuEr5Q+t4K2OfQr1mpHSeB+UjZ24SXK96Ugd1+PUGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N2ZSS8OhY/EbaPrQD5rU56vluGwzhrgs6UGIY9wpYv8i+2f/NhSXPSGazszRgWfE8
	 rIxKXNFG/j0hBnukx3ALPxrohAmTTd8PCYyo/2SMn/jexcexjpT7u6FbbBDKEhJkCz
	 oINEArjDrV04gf2t8mDUuxuPSXRni8VZ9n6m0WXOSi83ASwJDl3VgMWUReXmF/XeON
	 jLmEkYL/LtscgGdAdfij61S6weJbBTBnJHJeJT4B/NgMkACdIY4bR5zZpgy5na008X
	 iwdV0Y/QUSCqa1I/lVY3gM7MFSepDdnefi5ya9RJ3WFbVzmiQRNd4/nf5mECauGDTd
	 xKKKsqKMJfQew==
Message-ID: <sashiko-outbox-284662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 9/9] ntfs: stop readdir in an index that is not a
 tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-9-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
 <20261222-ntfs-metadata-folio-nofs-v7-9-7b0302ea8641@proton.me>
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
Date: Tue, 22 Dec 2026 17:02:33 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: 64-bit division by 82 in ntfs_readdir_fits() breaks
  32-bit builds
- [Medium] ntfs: ntfs_readdir_fits() bounds size by untrusted
  vol->nr_clusters
- [Medium] ntfs: local nr reset in ntfs_readdir_fill() defeats limit
  across batches
- [Low] ntfs: loop-invariant i_size_read() and division repeated per
  entry
--

commit b26d7f45b022b4c26e2702d893a97ccbc4da7f7b
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: stop readdir in an index that is not a tree

This commit bounds the number of index entries visited during
ntfs_readdir() based on the index size, returning -EIO if exceeded, and
adds cond_resched() and fatal signal checks to the walk.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index fb2a7762f220f..edcde693bfb8a 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -756,6 +758,29 @@ static int ntfs_ia_blocks_readahead(struct ntfs_inod=
e *ia_ni, loff_t pos)
>  	return 0;
>  }
> =20
> +/*
> + * Are there bytes for @nr entries in the index?  In a damaged one, seve=
ral
> + * entries can point to the same block, and those in it as well.  The wa=
lk down
> + * all these ways takes hours, although the index is small.
> + */
> +static bool ntfs_readdir_fits(struct ntfs_index_context *ictx, u64 nr)
> +{
> +	struct ntfs_inode *ndir =3D ictx->idx_ni;
> +	struct ntfs_volume *vol =3D ndir->vol;
> +	u64 size =3D vol->mft_record_size;
> +
> +	/* The size of the index can be wrong, too. */
> +	if (ictx->ia_ni)
> +		size +=3D min_t(u64, i_size_read(VFS_I(ictx->ia_ni)),
> +			      ntfs_cluster_to_bytes(vol, vol->nr_clusters));

[Severity: Medium]
Does clamping to vol->nr_clusters protect against a crafted boot sector?

parse_ntfs_boot_sector() computes vol->nr_clusters from the on-disk
number_of_sectors and only checks it against 1ULL << 32; it is never
checked against the backing block device size (vol->nr_blocks in
ntfs_fill_super() is unused).

A tiny image can advertise a multi-terabyte volume and matching
$INDEX_ALLOCATION size, inflating this bound to hundreds of billions of
entries and letting a non-tree index spin under ndir->mrec_lock.  Clamping
against bdev_nr_bytes(vol->sb->s_bdev) would bound the walk by the actual
device size.

> +	if (nr <=3D size / offsetof(struct index_entry, key.file_name.file_name=
))
> +		return true;

[Severity: High]
Will this 64-bit division break 32-bit builds?

size is a u64 and offsetof(struct index_entry, key.file_name.file_name)
evaluates to 82, which is not a power of two.  Since CONFIG_NTFS_FS has no
64BIT dependency, this emits a call to __udivdi3 or __aeabi_uldivmod and
fails to link on 32-bit targets; using div_u64() from linux/math64.h
avoids that.

[ ... ]

> @@ -790,6 +815,7 @@ static int ntfs_readdir_fill(struct file *file, const=
 struct dir_context *actor,
>  	struct rb_root ra_root =3D RB_ROOT;
>  	struct file_ra_state *ra;
>  	unsigned int nofs_flags;
> +	u64 nr =3D 0;

[Severity: Medium]
Does resetting nr to 0 on every ntfs_readdir_fill() call allow a non-tree
index to bypass the limit across batches?

buf is capped at SZ_32K and each struct ntfs_readdir_entry takes at least
96 bytes, so a batch returns after at most 342 non-skipped entries.  With
7 or more 4 KiB index blocks, ntfs_readdir_fits() allows over 342 entries,
so a non-tree index can fill batch after batch and return EOF.

Also, if ntfs_readdir_fits() fails after entries were buffered,
private->not_a_tree is set while private->end_in_iterate stays false.
getdents64() drops -EIO and the next call skips the private->not_a_tree
check in ntfs_readdir(), repeating the walk and logging ntfs_error().

Tracking nr in struct ntfs_file_private (and resetting it only when
actor->pos !=3D private->curr_pos) would enforce the bound across batches.

[ ... ]

> @@ -935,6 +961,16 @@ static int ntfs_readdir_fill(struct file *file, cons=
t struct dir_context *actor,
>  		if (!next)
>  			break;
>  nextdir:
> +		if (!ntfs_readdir_fits(ictx, ++nr)) {
> +			private->not_a_tree =3D true;
> +			err =3D -EIO;
> +			goto out;
> +		}

[Severity: Low]
Can the entry limit be cached instead of recomputed on every iteration?

When ictx->ia_ni is set, ntfs_readdir_fits() runs i_size_read() (an
acquire barrier or 32-bit SMP seqcount loop that prevents hoisting) and a
64-bit division on every visited entry, including skipped ones.

Since ndir->mrec_lock is held across the loop and ictx->ia_ni can only be
opened lazily once, recomputing the limit only when nr exceeds a cached
bound avoids that per-entry work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v7-0-7b0302ea8641@proton.me?part=3D9
