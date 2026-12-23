Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011799;
	b=kYEoYC/DeSqBTMhrq3VXlhjZgc69NRyx98MvKSjp446tw49y3yV+K0R//gTHa+snx+DG
	 aHqdKcrLoh1+8UuaRVNyZf+Jn2VRqRrqoiXlqSh+FEQobiAuyxBw1uYHrU86r8POs7ZSL
	 eBQ/Ba3zyx1Q3sz+0VzYNpQK84cXIZfIC/pyZk0T0Q7a9UNyu2NOQH2maKKBa43z6lr+z
	 BuwM6856wB6AgrgPbhP1OqfNl6X16T7nQ9diYKiL/3e0Zu5hXNUCjNIgngq444xqL9vOj
	 ffItnfXIKyIPxvvJ04HbIOH9roWHxNaHab3ejHS5r8c445EsPa3dGeBIVq88NLt3Vcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QCVSx5zN4fOZtzomyMmVvTPSz5VBzLSNsbAxDck4lJY=;
	b=rdcTQO9B8F0fn/QXtXcMBDwEt3S5p/T2ZIbmOYW30xEzOfYhEo6HT2AVY6hdoJ5KQbcV
	 emsH2KerjB7L/Oc/SaWrQPp0sD8jHLi+HIKVxKd2Wu12w/SjKXWMsRjjxZ3VgZecGZQMY
	 dLjtnK5wBWdzEz6FEkU6bwEV/R4ky7nQO3xo2jVWM1DtxybdhDyQk8NZCPbbUA28sgloE
	 kbSmTi8iGRRxTniTkN7/6XqSgrc/k+d7tb5qYHdB4vWsuwqzTNZB491Wa7NTQwYPD43EL
	 T/qqmQvg7jXFtmaOFWhbMAdiO2m1gyhh73l+MXtZFi5yVko+PvndKX3rhDCMncML1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpz4GKfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FB3606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpz4GKfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACBB71F000D9;
	Wed, 23 Dec 2026 07:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798011798;
	bh=QCVSx5zN4fOZtzomyMmVvTPSz5VBzLSNsbAxDck4lJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gpz4GKfWA1lCdxXNMO4dcyyTdBNcY+c6rmIyiMrFBckzDOAfOM3/wile0wDV3dl3R
	 DGLuPCticVwOLTeW/eNXttzYS/Ikd2DO8P5OnNQdH0XqS+9LGlFFtHsH5BhqcLTf2G
	 G37GqayBR5NZrInsRyPZDdT1twwDzpMnr8HZbqWChS/GpaRfuMDALIyjWG7cWVKlcV
	 Q+8QikXfWsTCStyZls6DZmhcpvyWnCbeYnH8oGnPejCi127RZtJovOBlINwiVSIHn9
	 /2N4dFXDfSmAvPHMlPfOVCedp0m5igRzwlHN9qerbUih3fO4lb4LhkPJyUAMX7wCLU
	 BBvrFw5A7y7pg==
Message-ID: <sashiko-outbox-285739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/10] ntfs: enable large folios for ordinary files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223071424.2567274-11-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
 <20261223071424.2567274-11-baolin.liu@linux.dev>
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
Date: Wed, 23 Dec 2026 07:43:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] ntfs: incomplete tail zeroing in
  ntfs_iomap_put_folio_non_resident()
- [High] ntfs: truncated invalidation range in fallocate skips
  straddling large folios
--

commit 1e10cc4eed97c7fe40765a15a888127b2fefe67e
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable large folios for ordinary files

This commit enables large page-cache folios via mapping_set_large_folios()
for ordinary uncompressed regular files, documents the new policy, and
narrows tail zeroing in ntfs_iomap_put_folio_non_resident() to the last
sector of the write.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..a86bde52759b0 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -708,6 +710,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mo=
de_t mode, dev_t dev)
>  		else
>  			inode->i_mapping->a_ops =3D &ntfs_aops;
>  	}
> +
> +	/* Enable large folios only for ordinary, uncompressed data streams. */
> +	if (S_ISREG(mode) && ni->type =3D=3D AT_DATA && !ni->name_len &&
> +	    !NInoAttr(ni) && ni->mft_no >=3D FILE_first_user &&
> +	    !NInoExtendSys(ni) && !(ni->flags & FILE_ATTR_SYSTEM) &&
> +	    !NInoMstProtected(ni) && !NInoCompressed(ni) &&
> +	    !NInoWofCompressed(ni) && !NInoEncrypted(ni))
> +		mapping_set_large_folios(inode->i_mapping);
>  }
> =20
>  static bool ntfs_non_resident_sizes_inconsistent(struct inode *vi,

[Severity: High]
With large folios enabled here, can ntfs_collapse_range() and
ntfs_insert_range() skip invalidating a large folio that straddles old_size
and offset_down?

Both functions only require offset < ni->allocated_size and call
ntfs_invalidate_pagecache(vi, offset_down, round_up(old_size, PAGE_SIZE)),
which invokes invalidate_inode_pages2_range() with start =3D offset_down >>
PAGE_SHIFT and end =3D (end - 1) >> PAGE_SHIFT.

When clusters are preallocated past EOF (for example via FALLOC_FL_KEEP_SIZ=
E)
and offset_down >=3D round_up(old_size, PAGE_SIZE), start exceeds end, so
invalidate_inode_pages2_range() does nothing and returns 0.

A large folio straddling that boundary (such as one retained across
ftruncate() because a GUP pin prevented splitting it) stays cached instead
of being invalidated or failing with -EBUSY, and later writeback can
overwrite the inserted hole or shifted extents.

Passing LLONG_MAX (or an end index of -1) to invalidate_inode_pages2_range()
would ensure straddling folios past old_size are covered.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 8b4c7a66cc03b..3dd81dfd6928d 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -12,52 +12,43 @@
>  #include "ntfs.h"
>  #include "iomap.h"
> =20
> +/*
> + * Zero what the copy may have brought in from the device past the
> + * initialized size.  iomap_write_begin() reads the sectors of the write,
> + * from round_down(@pos) to @end_up, into a folio that is not uptodate,
> + * through a completion that, unlike ntfs_iomap_read_end_io(), leaves the
> + * tail of the sector holding the initialized size as it is on disk.
> + * Nothing else of the folio was read for this write: what lies there was
> + * either brought in by ->read_folio(), which zeroes past the initialized
> + * size, or is not uptodate yet.  The zeroing therefore ends with @end_u=
p;
> + * with large folios, zeroing to the end of the folio would be many times
> + * the size of a small write.
> + */
>  static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_=
t pos,
>  					      unsigned int len, struct folio *folio)
>  {
>  	struct ntfs_inode *ni =3D NTFS_I(inode);
>  	unsigned long sector_size =3D 1UL << inode->i_blkbits;
> +	loff_t fpos =3D folio_pos(folio);
>  	loff_t start_down, end_up, init;
> +	size_t zero_end;
> =20
>  	start_down =3D round_down(pos, sector_size);
>  	end_up =3D (pos + len - 1) | (sector_size - 1);
>  	init =3D ni->initialized_size;
> +	zero_end =3D min_t(loff_t, folio_size(folio), end_up + 1 - fpos);
> =20
>  	if (init >=3D start_down && init <=3D end_up) {
> -		if (init < pos) {
> -			loff_t offset =3D offset_in_folio(folio, pos + len);
> -
> -			if (offset =3D=3D 0)
> -				offset =3D folio_size(folio);
> -			folio_zero_segments(folio,
> -					    offset_in_folio(folio, init),
> -					    offset_in_folio(folio, pos),
> -					    offset,
> -					    folio_size(folio));
> -
> -		} else  {
> -			loff_t offset =3D max_t(loff_t, pos + len, init);
> -
> -			offset =3D offset_in_folio(folio, offset);
> -			if (offset =3D=3D 0)
> -				offset =3D folio_size(folio);
> +		if (init < pos)
> +			folio_zero_segments(folio, init - fpos, pos - fpos,
> +					    pos + len - fpos, zero_end);
> +		else
>  			folio_zero_segment(folio,
> -					   offset,
> -					   folio_size(folio));
> -		}
> -	} else if (init <=3D pos) {
> -		loff_t offset =3D 0, offset2 =3D offset_in_folio(folio, pos + len);
> -
> -		if ((init >> folio_shift(folio)) =3D=3D (pos >> folio_shift(folio)))
> -			offset =3D offset_in_folio(folio, init);
> -		if (offset2 =3D=3D 0)
> -			offset2 =3D folio_size(folio);
> -		folio_zero_segments(folio,
> -				    offset,
> -				    offset_in_folio(folio, pos),
> -				    offset2,
> -				    folio_size(folio));
> -	}
> +					max_t(loff_t, pos + len, init) - fpos,
> +					zero_end);
> +	} else if (init <=3D pos)
> +		folio_zero_segments(folio, start_down - fpos, pos - fpos,
> +				    pos + len - fpos, zero_end);
>  	folio_unlock(folio);
>  	folio_put(folio);
>  }

[Severity: Critical]
Can this leave stale on-disk data past ni->initialized_size unzeroed in an
uptodate folio after a short copy?

Because ntfs_iomap_folio_ops does not provide read_folio_range,
__iomap_write_begin() reads [round_down(pos, block_size), round_up(pos +
bytes, block_size)) via iomap_bio_read_folio_range_sync() without zeroing
past ni->initialized_size and marks those ranges uptodate.

However, __iomap_put_folio() passes written (copied or 0) as len, not bytes.
On a short copy in iomap_write_iter() (for example a multi-page write hitti=
ng
an unmapped user page), end_up and zero_end stop at the short length (or ze=
ro
nothing when len is 0), leaving the trailing read sectors unzeroed.

If the short write does not advance ni->initialized_size (such as into
preallocated clusters), ntfs_write_rollback() skips zeroing and the stale
on-disk bytes remain exposed in the page cache to pread() and mmap().

Implementing write_ops->read_folio_range to zero past ni->initialized_size
before iomap_set_range_uptodate() would avoid both full-folio zeroing and
stale-data disclosure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223071424.2567=
274-1-baolin.liu@linux.dev?part=3D10
