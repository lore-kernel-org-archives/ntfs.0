Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618819;
	b=v98VGTe9qiIzX1b9hi7/HUNzjb2gRkH2QnySiMiMb9l+wri7d0rP13j0rYGdNack9FbG
	 K/N/4kmAtsY+kCncdl8hps0U227Cw49ciJbHScMtukOcDcOwUDa8WRTQRiPyARiEeG6Hn
	 fTfUioRJlScYQKVh4TdQIIk5k6lvgzHrBMJKGE1tk8o2zBKxbthoxo085PAj2abJYB5Y1
	 f1YWzRoqNEA/aXSTeZwchhC3XxVTuS2PF2EDkOtIdEPLqygSxmzkLYgY6h9iDw5gVQEUy
	 JefqipAG7E+o+UggPp/QP6TMMjTeaybfOadM0aT0CLHzElflDu5oho6Zr6QokUAVyZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qakyRqZdM9QUQ+OH2YxvjKnF5iYSCbrY3Wcu8aDBn40=;
	b=cTE+sPKuMUTRs93cAtryW322q43px3358SOPs52XKwMsuJwqFyRF1nn6CI3Bq+mTASrV
	 bfsKj2x5ON4uwO5jcwwgnDIoXRnDhOcpxorLTUXMmI/p/tlqXV/8M3FywlGyH3typFjpZ
	 NPqAYjOuD//AKDg8Vy7yokD9zgKJbzsWfXnxIc0x8MrQPtHrMpVEKPZu+EHrABb+I0jsM
	 9l++vVn1HO4+e8Byf3IAzmA6tZtDfAFZY9GSbqy8gPHJqyFn9AtdZuKJDzHDMUzgUL4cv
	 Zet/fPoFCDFTZzQD4RY1LmfnEWf+ADBEC1HCot4CbV+VGJY13Yz0jKwrWyYXLK1H6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfCiUw1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE8B606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 08:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IfCiUw1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72121F000DA;
	Wed, 30 Dec 2026 08:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618819;
	bh=qakyRqZdM9QUQ+OH2YxvjKnF5iYSCbrY3Wcu8aDBn40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IfCiUw1zmH8BqHozZwLDDZtpuosGtgJ91It0P7WEwPeuFhFGP8AAZTHRo78S3DGYr
	 gVNT3pM+9kaP1qfDS0BGJIHAY+XWoBHLpOCPHnn757+LJeUMCYkFQQaAJ0zTVnm9Mg
	 6bOhCg/yAS9hJRdIonqfhCmUk+rxUEI5Cgy00PDr2YE3sS1CC8gsW3ys8l7DbuXC+P
	 dg5U/t1rHbEGfdWpzXo+hFUY6uENkZdev0V8DB+lRXj+kUBaX8hotq1BcIkouIN5kM
	 kGOI3mVGUhQu2ko516lfTKtY4EEFxYHeIcgmji80E1aQ5Dbe6UAyqhTEOZseYGukZW
	 pEXIteQ1Mkl6Q==
Message-ID: <sashiko-outbox-292469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230080824.95984-2-zenghongling@kylinos.cn>
References: <20261230080824.95984-1-zenghongling@kylinos.cn>
 <20261230080824.95984-2-zenghongling@kylinos.cn>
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
Date: Wed, 30 Dec 2026 08:20:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path size_lock rwlock causes IRQ masking and
  cacheline 0 bouncing
--

commit 2c9c589bca064428fa2609a5b9a036b18d95050d
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() /
read_unlock_irqrestore() on ni->size_lock across the NTFS iomap read,
write, and bio completion paths.

Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index b03d5f647e1a3..4b977132180c5 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -20,14 +20,21 @@ static void ntfs_iomap_read_end_io(struct bio *bio)
>  {
>  	int error =3D blk_status_to_errno(bio->bi_status);
>  	struct folio_iter iter;
> +	struct ntfs_inode *ni =3D NULL;
> +	unsigned long flags;
> +	s64 init_size =3D 0;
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

[Severity: Medium]
Can taking read_lock_irqsave(&ni->size_lock) on every hot-path snapshot of
ni->initialized_size regress throughput and multi-core read scaling?

ntfs_iomap_read_end_io() runs on every buffered read and readahead bio
completion, and ntfs_iomap_put_folio_non_resident() does the same on every
order-0 folio during buffered writes (ntfs_read_iomap_begin_non_resident()
also takes it on every mapped extent lookup).

Each read_lock_irqsave() / read_unlock_irqrestore() pair disables local
IRQs and performs two atomic updates on the qrwlock.  Since size_lock sits
at offset 0 of struct ntfs_inode next to read-mostly fields like state,
mft_no, and vol, concurrent readers bounce cacheline 0 across CPUs.

Since these readers only load a single s64 scalar, a lockless helper
modeled on i_size_read() (using READ_ONCE()/smp_load_acquire() on 64-bit
and a seqcount on 32-bit SMP) would avoid IRQ masking, atomic updates, and
cacheline bouncing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230080824.9598=
4-1-zenghongling@kylinos.cn?part=3D1
