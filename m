Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131579;
	b=2xUQJmEWZSyyCbUGwvuN8pqxG9ZSpKdmBLC3wCEC/DfZasW0Tp6jAWcDcP7S3Pla3jta
	 7MUqw4wVLeWrb7cDEUbB9kb6koOC7rFkZotGJCXiLBHgsFd/onT4orFBeJCAhgT+1znWM
	 HlTcFctW/QRNA6zIguDnDHjR07YCFaorcL8qiQXCAjfsz+5fulxau6ClaOMr8low9/BEI
	 wwERkRlkcZXPUIRNThPoU0Bv33XiXxjMDfeYYM+i/iRa46BfVsGM6ajZOivmnMU1giZNW
	 8wrIVEvxk3xqYTJcDIJLuglU6V4eAWZoydxtFWzaj6Qvs9RF0ErNJf+B51zJ+lUpDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dyzbMX8RSiuK7krdbLbbCahiX89kxgw+QqzfWV6OUHQ=;
	b=yDTTdMqcqY/+8CxEoel4ihDb39vLF/pM4OfN+teqB7gFHotuarHRAcaKqQpLEtjrbCf6
	 1sSGUM6S3pV62r1PL7kqaLCy5JktcSvyGymg7ryY6HMPKIUkkfMAtAxVhk9aIyjqC6TM1
	 JbhtpsfyCy4yjWV8GJ4cICONDCwzf1j9I9T4RC7BOpMSv442JH0w+V9phE8DyNSDjAVeF
	 MSEYbaHipXo28q8EQrSQNe5Lt82paAsc7tDbAdp014+VJ/cJOiuywey7wOGip09N1X8vD
	 FXpNAAWu8FMRQci5o5U2eFAVl6VWRwGvxvavDTraFAdct9d2uANyfm73QQ3rZntKXow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsQrX1Fu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC838606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsQrX1Fu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F2D1F000DC;
	Thu, 24 Dec 2026 16:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131578;
	bh=dyzbMX8RSiuK7krdbLbbCahiX89kxgw+QqzfWV6OUHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsQrX1Fui0MUzdvZdbnbthav4mF5KEXx07ntBdjmuqA/p3dfOVi5iba00HKkkJ+sM
	 kAtKUF1gPnMvjrG6alIvNyAqS2r6LxM/T08Vof2J/IYKtWwj23futb3WQj2X0qAaNM
	 fQzbg/B1DeEl5ulfKKO2/zbpfF5kRMiIYI1aWLk1OxLhqKliHg0ZlRrgl7ANs5I66F
	 qP/GTWlki2Shn/valupyiYrjlSG7mF8MelLkznJ/C/PaN76e1oPAPUUcc0S1q/p4d2
	 c17s8S4WVKPpvyPGIp5jYhp7BwWqBidoUloiEfkQybJWyQf8RUpVDFcZPi2suPtUdL
	 HsFJcANZ8srQQ==
Message-ID: <sashiko-outbox-287543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/10] ntfs: complete compressed reads at folio
 granularity
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224163956.715504-8-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
 <20261224163956.715504-8-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 16:59:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: redundant dcache flushes and zeroing in
  ntfs_read_compressed_block()
--

commit a32fc644e42751c978d1d173c09917bd913af61f
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: complete compressed reads at folio granularity

This commit updates ntfs_read_compressed_block() and ntfs_decompress() to
read all compression units overlapping a target folio before marking it
uptodate and unlocking it, while completing neighbouring base pages
independently.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 4e0641166054e..8eaa9542f24c1 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -124,6 +124,24 @@ static inline void handle_bounds_compressed_page(str=
uct page *page,
>  	}
>  }
> =20
> +/* Complete neighbouring base pages, but keep the target folio locked. */
> +static void ntfs_end_compressed_page(struct page **pages, unsigned int i=
ndex,
> +				     struct folio *target, unsigned int *nr_completed,
> +				     loff_t i_size, s64 initialized_size)
> +{
> +	struct page *page =3D pages[index];
> +
> +	handle_bounds_compressed_page(page, i_size, initialized_size);
> +	if (page_folio(page) =3D=3D target) {
> +		(*nr_completed)++;
> +	} else {
> +		SetPageUptodate(page);
> +		unlock_page(page);
> +		put_page(page);
> +	}
> +	pages[index] =3D NULL;
> +}

[ ... ]

> +	if (nr_completed =3D=3D nr_target_pages) {
> +		loff_t end =3D min_t(loff_t, i_size, initialized_size);
> +		size_t valid =3D clamp_t(loff_t, end - folio_pos(folio),
> +				       0, folio_size(folio));
> =20
> -	ntfs_debug("Failed. Returning error code %s.", err =3D=3D -EOVERFLOW ?
> -			"EOVERFLOW" : (!err ? "EIO" : "unknown error"));
> -	return err < 0 ? err : -EIO;
> +		folio_zero_segment(folio, valid, folio_size(folio));
> +		flush_dcache_folio(folio);
> +		folio_mark_uptodate(folio);
> +		err =3D 0;

[Severity: Medium]
Does this flush the dcache and zero the uninitialized tail redundantly for
the target folio?

ntfs_end_compressed_page() runs handle_bounds_compressed_page() on every
target subpage, zeroing past initialized_size and calling
flush_dcache_page().  The completion path then calls folio_zero_segment()
and flush_dcache_folio() on the whole folio.

On !CONFIG_HIGHMEM, folio_zero_segment() unconditionally calls
flush_dcache_page() for every subpage even when valid =3D=3D folio_size(fol=
io).
On sparc64 and parisc, each flush_dcache_page() on a mapped folio flushes
all N pages via flush_dcache_folio(), causing O(N^2) page flushes.

When initialized_size < i_size overlaps the folio, the uninitialized tail
is also zeroed twice.  Moving handle_bounds_compressed_page() into the
non-target branch of ntfs_end_compressed_page() and guarding
folio_zero_segment() with valid < folio_size(folio) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224163956.7155=
04-1-baolin.liu@linux.dev?part=3D7
