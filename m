Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826203;
	b=eb636/bC+cbtwNkUa7BSpVxREketmtCRRFUc/AKdZwRzXQi2OnBkBF77npvEe7+4X1Gm
	 DEgjPmkn4G7vid0Nl64afnz69/XubuEri8uU1c2+oxN5X0BqrO718JornQM/nkcArz660
	 ymKGE41xrLwISrLA+4/gXjwdXvh1RNptKrKN7nLJgcWdI1DOicyXOPowG5AosFljTZcLE
	 za6ddRQ50/8HhgP3fE0onCy43Qc5acvsWjMA8993lDEArCklFrgKEzwugXhqNDMDvOhMo
	 LR7qB+UTNpTdWf1EEFJ53lsshBcN9O3MfZeVMA1M1hdTNmPiZbecwwIeb0shWp/JzHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WbCLiZ5enAh/xqL8lkWh948Vug6tm2BJzL4JEJx0yY8=;
	b=Fhka8MyLHVJZPPYugveZ54oU4ZBAOznzPG/Mo9UkXdjH8v52rGpL/p5+REmUkEJn3IzF
	 c322La+wKxg7MH8cz1g0b36Dwv0NVgAbCrY3ZV6rj6tE9KXcfla0vfAnSl8Qeyii+wYP2
	 Ffg4xGRm0prgi0KafmILsivkkUBM6So+m9jFzLBSPmHqCZayTPU+iLCy2q/NEAeZee1f5
	 znvyaQvtdi0YCyv1eMfEtNr7dBQ+OsE2ZdQ0+sLeCPEOgkOt4t/SK0MddQ0Qv7nyD65Ew
	 XsYTGntad/GpmZ5b7iPthCSngbyF269MliUIoqo1TkbKH/wJdFX9n8HVb4YtXeDSAQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwEtUNGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A999F606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 04:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwEtUNGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F22D1F000D9;
	Mon, 21 Dec 2026 04:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797826203;
	bh=WbCLiZ5enAh/xqL8lkWh948Vug6tm2BJzL4JEJx0yY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SwEtUNGeR2nZOEll0FXzIW0zOPL0mXcUk+u6M3Z19cxvOnksinoKR6SGcU4C+5E3h
	 oU408pnRoeaw2n7omkiW3yqASwnYDpHEBrm4LdAU6YVkTXwJZcYWwdgB90UypewOtk
	 PuzdHnUij1fi/ULy8HAiHj8LEtefQjm9FOipW0GCRdGFmfZXZg2CgmuyLHhGqpPG+6
	 hlRWTchqHJ8n94FLyOvah38+kGo8Wm+G+2WTkkKhZwFlBvR07zlizfgrBIAwRWipYS
	 B7F9lSzDemFM2OQlx62QQthaRFUXQAEC/XnW2xtkbhjBE0YD1axwcT+XaQRiFL4ElW
	 2mFwciLuGyK5g==
Message-ID: <sashiko-outbox-280930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221034158.102557-3-zenghongling@kylinos.cn>
References: <20261221034158.102557-1-zenghongling@kylinos.cn>
 <20261221034158.102557-3-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 04:10:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: hot-path read_lock_irqsave() on size_lock adds IRQ and
  cacheline overhead
- [Low] ntfs: uninitialized init_size before loop in
  ntfs_iomap_read_end_io()
--

commit ec623a182ffbce491d13baea95dbd81e642a2895
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in the NTFS iomap read,
write, and bio completion paths with read_lock_irqsave(&ni->size_lock) so
each decision uses a single consistent snapshot.

Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4d..44a7e9e570213 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -20,14 +20,21 @@ static void ntfs_iomap_read_end_io(struct bio *bio)
>  {
>  	int error =3D blk_status_to_errno(bio->bi_status);
>  	struct folio_iter iter;
> +	struct ntfs_inode *ni =3D NULL;
> +	unsigned long flags;
> +	s64 init_size;
> =20
>  	bio_for_each_folio_all(iter, bio) {
>  		struct folio *folio =3D iter.folio;
> -		struct ntfs_inode *ni =3D NTFS_I(folio->mapping->host);
> -		s64 init_size;
>  		loff_t pos =3D folio_pos(folio);
> =20
> -		init_size =3D ni->initialized_size;
> +		/* One bio carries one inode's folios, and they stay locked. */
> +		if (ni !=3D NTFS_I(folio->mapping->host)) {
> +			ni =3D NTFS_I(folio->mapping->host);
> +			read_lock_irqsave(&ni->size_lock, flags);
> +			init_size =3D ni->initialized_size;
> +			read_unlock_irqrestore(&ni->size_lock, flags);
> +		}
>  		if (pos + iter.offset < init_size &&
>  		    pos + iter.offset + iter.length > init_size)
>  			folio_zero_segment(folio, offset_in_folio(folio, init_size),

[Severity: Low]
Can leaving init_size uninitialized before the loop trigger a
-Wmaybe-uninitialized warning under GCC W=3D2?

Because struct ntfs_inode precedes vfs_inode inside struct big_ntfs_inode,
NTFS_I() subtracts a non-zero offset and GCC cannot statically prove
NTFS_I(folio->mapping->host) !=3D NULL on the first iteration.  With W=3D2 =
and
-Werror (or W=3D2e) this fails the build.

Initializing init_size =3D 0 before the loop avoids the warning.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 616a40a7925ab..9f3643b97cce3 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -17,11 +17,14 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  {
>  	struct ntfs_inode *ni =3D NTFS_I(inode);
>  	unsigned long sector_size =3D 1UL << inode->i_blkbits;
> +	unsigned long flags;
>  	loff_t start_down, end_up, init;
> =20
>  	start_down =3D round_down(pos, sector_size);
>  	end_up =3D (pos + len - 1) | (sector_size - 1);
> +	read_lock_irqsave(&ni->size_lock, flags);
>  	init =3D ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);

[Severity: Medium]
Does taking read_lock_irqsave(&ni->size_lock) here, in
ntfs_iomap_read_end_io(), and in ntfs_read_iomap_begin_non_resident() add
avoidable IRQ-disable and cacheline overhead on the hot I/O paths?

ntfs_iomap_put_folio_non_resident() runs per folio in iomap_write_iter(),
and ntfs_iomap_read_end_io() runs on every read bio completion across CPUs.

Because size_lock sits at the start of struct ntfs_inode alongside hot
read-mostly fields (state, mft_no, vol, type), the rwlock atomic updates
dirty that cacheline and cause cross-CPU cacheline bouncing on concurrent
reads.

Since these paths only snapshot the single 64-bit initialized_size field, a
lockless helper like i_size_read() (smp_load_acquire()/READ_ONCE() on
64-bit, seqcount on 32-bit SMP) could avoid disabling interrupts and
dirtying the inode cacheline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221034158.1025=
57-1-zenghongling@kylinos.cn?part=3D2
