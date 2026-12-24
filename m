Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132211;
	b=L0yY7Ucdbh6Zx+pJc+oCMVe7rU59uNqaeuZJkuKSfu8XO3T3Sn7YuS6f1n6+iYHNjMBv
	 AFOgnOVJq52iv0kO6Lo+9O5pvvvjmcwe4ZFUtXaV1E9hfFXk5Cc2RblL9IYhMh7bF5aed
	 BcHPO5w6PmqHicOYMOKBpiflRktCBgrMkSdZVy+tUkXpAxvx1fXGQgzQwiaq0SDYBqtwX
	 eUAbInn8TVNW6PmPXBmnMzzMI0YJ5QoPeCaAjO/TCmvrw1Js8AupN5L9wrq+hpvIWakxE
	 OF989wIDh/P+d05N2atehb4RNQJ2Z1ExVqL/vSTLvGx1iJTjlHkAYoSzJFJ7Uu7ElIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=svvhqvj8Nus846f4QCXljYmzlQCVyThJ6gOLWDrAugU=;
	b=dAD0OEfzU8O/f9nw7yi5xz6LjiRvh+rcJSNc/pUwzfgLSINohUl/lA8uUUXqmEd3XfNP
	 L+94jIUav35YVnS2sSahKkDohFjNEb9Mks1n4lK73bTg1wz3zwxIykYCVXMrDJO6dgf8u
	 /g+8/S6pcSVatpWWaN/fn0NKbfhtUwfW4GfycyfJnaqrC24jJIUyaHVXPuUq8H2IX86/m
	 HV/HGHKvq7WaWoGg6ldQmP0T0HQCuV0oBhFRoHvqIUBQyIgpGLPNs86zaHaq+pX87M5n8
	 4sUcyabQdHjRuQu/j6YIE3qSx+8O/wfHYlIVoG2A3L46viniahN4c1hHOfD6upaSV/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtVD20hS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0F7606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 17:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtVD20hS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB04D1F000DC;
	Thu, 24 Dec 2026 17:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132211;
	bh=svvhqvj8Nus846f4QCXljYmzlQCVyThJ6gOLWDrAugU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AtVD20hSLn1DPKYJKSc57oTVZCa4ngHU10lWZ2gIr3VYr2vrn455Vin8ovqM6X/ts
	 qLjBuiFGJAYLlTg/v38SmrPU9y9gfT8oIOaLDBmskPKd1ssfB/F97IpQFq+nmnu64S
	 f7Mr184dC51sT4/ZsnDFvGSa6QEaGIXaSp/+voF7Nh38Ot5ii6mAfFuMErpcothcG+
	 TuYWFXec74HssoVocMbS6lpiaLx494ELwAqzDwUaSWCm4ely0BHK2YoCTCknhuFiIk
	 98P1DCR928MbiAgBD+oMFDc5Pcb7aTTq85qfkAlEECxTL7ys/PFQcXPVn5jyU4n02u
	 0tA4nUgeqW8kQ==
Message-ID: <sashiko-outbox-287557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/10] ntfs: enable large folios for ordinary files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224163956.715504-11-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
 <20261224163956.715504-11-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 17:10:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ntfs: incomplete tail zeroing in
  ntfs_iomap_put_folio_non_resident()
--

commit 3f13680d38bc8354b5a31efd9d490f21d1ff8ce4
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable large folios for ordinary files

This commit enables large page-cache folios for ordinary regular files and
limits zeroing in ntfs_iomap_put_folio_non_resident() to the last sector of
the write rather than the end of the folio.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 1661494e6dd38..c76f956b2756d 100644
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
Can computing end_up from len leave sectors read past ni->initialized_size
unzeroed in the page cache on a short write?

__iomap_write_begin() reads the non-uptodate sectors for the full planned
write length bytes via iomap_bio_read_folio_range_sync(), bypassing
ntfs_iomap_read_end_io(), and immediately marks them uptodate with
iomap_set_range_uptodate().

When copy_folio_from_iter_atomic() takes a short copy (for example, a user
buffer crossing into an unmapped page), iomap_write_iter() passes written
(copied < bytes, or 0) rather than bytes to __iomap_put_folio().

end_up then stops short of the trailing sectors already read past
ni->initialized_size; if len is 0 at a sector-aligned pos, end_up is
pos - 1 and nothing is zeroed at all.

Once folio_unlock() runs, those sectors stay uptodate in the page cache
with raw on-disk data, exposing stale disk contents to pread(), mmap(), or
splice().  ntfs_write_rollback() does not cover non-extending short writes
or concurrent mmap()/splice() readers that do not take inode_lock.

Implementing iomap_write_ops::read_folio_range() to wrap
iomap_bio_read_folio_range_sync() and zero past ni->initialized_size over
the read range before iomap_set_range_uptodate() would avoid both the data
exposure and full large-folio zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224163956.7155=
04-1-baolin.liu@linux.dev?part=3D10
