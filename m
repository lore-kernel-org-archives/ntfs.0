Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945882;
	b=0m/3SusqaVeNo+4N0ZoMMtAgSobqtSUw4nmUHS6RGq0lDkcylwItRq2456X7+HjKoC9P
	 N0uiImCHfBtag12TpiCRooH4n6cMuRK+ro7D2Y1vGyMtL0/hSe0LkXekbmdvgjyN7xRPG
	 amdVdii5hoB6WTK8mMGwQsjh8aGlNy4sGEGPPqr2BhgObjEIHPTlmv15eVnBy0o7+WIHA
	 AvsWzOKP89O3BfpfbApwnLhQOuQ59U4bHSguPPK/CPAykV6BYi2FSp85JQ+U5l0QoT8l5
	 d1y+Q8B8rOZkWX8LGFJM548Cz50lXNjmgYV30Hcm07TvV5IMktfOIiCHcmVOqGImQkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=skHrmsqhsqG1qL+ZpZ5tI61pFNYufWt89iv6cRYn48U=;
	b=lx2ygloTtaKQ7CE++jF3IX7BpiHBgq7qVpeQC7Z5OhGHgskVPTY8kOAnoZpncV6nlOsX
	 twVyH+6iBHPqMd+XhnKwKtQ6/YVfW3pogosI65HmXK+qQXs/L4rshtYlThjH8mb5b723g
	 +aVFOuG2/BPo/G345b9RF5rlHRV0MGsaVZE2Abki6sx1vG0hUezNRwFHZ9oggR1GRAq8z
	 dYzDv1odQ8waYA61fGIzjp3DqA/Vua/6aIW4t0mlUfvdbv30kqU9txVExzHlxaKGVl1+G
	 0tngwE9U5fBWgmIRLTf4Zcn2nBbo0kzqHSbsnhrgXaXq5XvfJHP+3/i2BTLPm8KEMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZuy6Uwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4835A606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZuy6Uwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9BC1F000D9;
	Tue, 22 Dec 2026 13:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945881;
	bh=skHrmsqhsqG1qL+ZpZ5tI61pFNYufWt89iv6cRYn48U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EZuy6UwxC/63KPNUmOamyMvz4mvL78obxcHNj4H7mEpG04t+2PfKkDwSCWbtV4zIK
	 236Q9RVABenHsMo+fWJu6lHQn+RPbrNkCl5KMzHhqn5n6r0VMl5wqt1Mp6jotSjbJZ
	 yvjQIcafS07c9K6DNA6fYDB883VbKoJLq0rw9X6UhD04Xw252oPE7FNZFmbcpsqWVD
	 pxWNjT2LSV4zwQznfl5n91v+JcXAMIEP2D7q4Q5mkXQy3Ha9SeMndBpfcrOthr3cYi
	 hX0eXiPsyI5KDweiYIgw/riso/j8aFpTF+Mxv+/y9G9lEg7Pc1nj36NZMplVRDhHHa
	 A9v0Y1fCoc/dg==
Message-ID: <sashiko-outbox-284382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 9/9] ntfs: stop readdir in an index that is not a
 tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-9-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
 <20261222-ntfs-metadata-folio-nofs-v6-9-47e4585bdaf1@proton.me>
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
Date: Tue, 22 Dec 2026 13:24:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: per-call nr reset in ntfs_readdir_fill() defeats limit
  and drops -EIO
- [Medium] ntfs: signed loff_t overflow in ntfs_readdir_fits()
- [Medium] ntfs: unvalidated ia_ni i_size bypasses ntfs_readdir_fits()
  entry limit
- [Low] ntfs: commit message contradicts DOS-name readdir behavior in
  fs/ntfs/dir.c
--

commit 29c0fff83893f1bd441a840bde4b9392084042f9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: stop readdir in an index that is not a tree

This commit counts visited index entries in ntfs_readdir_fill() and
returns -EIO when the count exceeds what can fit in the index.

Link: https://github.com/xerrni/linux-ntfs [1]

> With 30 blocks that each point to the next one twice, that
> is a billion times, with the mrec_lock of the directory held. The check
> for unsorted names does not end this when none of the names is shown,
> for example because all are DOS names.

[Severity: Low]
Is this description accurate for the current ntfs_readdir() flow?

ntfs_readdir_fill() copies all entries into buf without filtering DOS
names and drops ndir->mrec_lock once the buffer fills.  In ntfs_readdir(),
when ntfs_filldir() skips a DOS name it returns 0, so the loop still
advances actor->pos, sets last, and updates private->key.

On the next call, private->key_length is non-zero and the unsorted-name
check still runs.  The path that actually loops under ndir->mrec_lock
without filling buf or checking sort order is the ie_pos < actor->pos skip
loop after a seek.

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index a4ca190e5349e..1183d8a5e4a8b 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
> @@ -745,6 +745,26 @@ static int ntfs_ia_blocks_readahead(struct ntfs_inod=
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
> +	loff_t size =3D ndir->vol->mft_record_size;
> +
> +	if (ictx->ia_ni)
> +		size +=3D i_size_read(VFS_I(ictx->ia_ni));

[Severity: Medium]
Can this addition overflow signed loff_t on a crafted index allocation
attribute?

ntfs_read_locked_index_inode() copies on-disk data_size into i_size after
checking only cluster alignment and ordering against allocated_size.  When
mft_record_size >=3D cluster_size and data_size is S64_MAX rounded down to
cluster_size, adding mft_record_size overflows signed loff_t.

That is undefined behavior (trapping under CONFIG_UBSAN_SIGNED_WRAP), and
the unsigned sizeof() division or u64 comparison on the next line turns
the negative result into a huge unsigned limit, disabling the check.
Using u64 for size avoids both problems.

> +	if (nr <=3D size / sizeof(struct index_entry_header))
> +		return true;

[Severity: Medium]
Can an inflated on-disk data_size on ia_ni bypass this limit even without
overflowing size?

ntfs_read_locked_index_inode() does not bound AT_INDEX_ALLOCATION
data_size against the volume size or mapped runlist, and
ntfs_mapping_pairs_decompress() leaves any unmapped tail as
LCN_RL_NOT_MAPPED.

A tiny 30-block image can declare a 16 TiB + 4 KiB data_size, which also
truncates dir_ra->ra_pages to 0 in ntfs_ia_blocks_readahead() so readahead
is a no-op.  ntfs_readdir_fits() then permits over 10^12 entries, letting
a seeked walk spin under ndir->mrec_lock.

[ ... ]

> @@ -778,6 +798,7 @@ static int ntfs_readdir_fill(struct file *file, struc=
t dir_context *actor,
>  	struct rb_root ra_root =3D RB_ROOT;
>  	struct file_ra_state *ra;
>  	unsigned int nofs_flags;
> +	u64 nr =3D 0;
> =20
>  	*used =3D 0;
>  	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);

[ ... ]

> @@ -923,6 +944,10 @@ static int ntfs_readdir_fill(struct file *file, stru=
ct dir_context *actor,
>  		if (!next)
>  			break;
>  nextdir:
> +		if (!ntfs_readdir_fits(ictx, ++nr)) {
> +			err =3D -EIO;
> +			goto out;
> +		}
>  		if (ie_pos < actor->pos) {
>  			ie_pos +=3D le16_to_cpu(next->length);
>  			continue;

[Severity: Medium]
Does resetting nr to 0 on every ntfs_readdir_fill() call make this check
unreachable during normal forward readdir on multi-block directories?

Each non-end directory entry is at least 82 bytes and buf is capped at
SZ_32K, so a forward ntfs_readdir_fill() call stops at <=3D 400 entries.
Even two 4 KiB index blocks allow 576 entries (and 30 blocks allow over
7700), so ntfs_readdir_fits() never fires across batches.

When it does fire on a 1-block directory with *used > 0, ntfs_readdir()
still emits the buffered entries and advances private->key.  getdents64()
then returns the byte count instead of -EIO, and the next getdents64()
call resumes with nr reset to 0 and can return 0 (EOF) instead of -EIO.

Persisting the entry count in struct ntfs_file_private and resetting it
only when the directory position changes would handle both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v6-0-47e4585bdaf1@proton.me?part=3D9
