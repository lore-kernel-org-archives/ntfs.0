Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020936;
	b=hUqgMlcuNLN+XNMUnEJvsKucVHOG3Vjem7ln0sqjiqbPJNYtCc6lGhABJ2jZG6nqWP8o
	 guGXIGq0Z0inF/g8dtGHAg2o3KxDbg9sVXAGRQBZHTzHRP+lSXYsyJlDCk7MNZJRMN54S
	 uDX8vmm5sg7fCRNxYtHZo4wuA4fDxOBMfalgUQfArYqtH4EtDq+2DsKNL1IKvESO9uc5P
	 p0lnY6LINT115K257ou14MSLpxpMZZ+ZRCIn+UM9Shs6o4nIE0FK9eNNhcfciq19BsgjV
	 GJjL4gs8vpRr+3+3gHzcIQpBaVVfammw23rkEbidQPAJKWUH784/NJz4uaD322EDaJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=60rLHoDRSs852Ur/jGqjQ7gO6+70TT50+Lge+Gdt+UU=;
	b=Ys/oeOTZNdJgU4j6QD5KweC6dBeF3US6Egk32rOYrkKyYvLEjAqUCkruNtiEB1SiWORF
	 n9ltsOw0dAeeV8mwjTKz2JqtnRsl6tFHhhXpjnUCwynWgqT6cwSiMjeaGlKeQczmeuoDn
	 43vFA7k7OBu6bHkZSoaemfCO4PSDayAMolGkBwqOQZmBzP2tWCElpqVMP+u5Gk/LqzUjv
	 uYd2fWU9dx/Bv7ZKqrAYzdfMmEwpselEPiGLqukVn6vpYeVnj17Fm3WIVwpgXramoI71f
	 wz4ZEG84YEy0pH4xtKJJ1R8sexW0GS9wIrjVfPhTaA+KBiC9tA/RTtQyAeVM1GLC6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs1WWRW+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBA8606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 10:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs1WWRW+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47C21F000D9;
	Wed, 23 Dec 2026 10:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020936;
	bh=60rLHoDRSs852Ur/jGqjQ7gO6+70TT50+Lge+Gdt+UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rs1WWRW+DsTKdV31ZgRU2iYCOFC9po1DfXBRHNHQ2UTV/BRTypcvyz5HT8gL1WIKK
	 TN+HmDreBZHXTdz8xYvJpNp6eHzK+gF6m8Vd69GhjMVuGQ468cBs7w26P6u51tspZ0
	 MFKM7WZ3Ght6o11k8GPAQU0pmz6MiNCKiRSQyyjLmA2TsZGeCZnGrdw4zW7DJMJF0Z
	 lt/GT0qWqPAH2nq9CQRp7qEoh8jAbbpnqWnZgcuTPdRfFmB2JB1w2rWR8/z3r002mE
	 aw90N4kASQhdrppp0LhnUDEWUia+foNw51fnV6+jUOn+yYjHMz1GiNCfD1wse106uq
	 ONiTUWepG1pCA==
Message-ID: <sashiko-outbox-285903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223100034.2087236-2-zenghongling@kylinos.cn>
References: <20261223100034.2087236-1-zenghongling@kylinos.cn>
 <20261223100034.2087236-2-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 10:15:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path size_lock rwlock contention and cacheline 0
  bouncing in iomap
--

commit ce4fcadd6a0ebec9ea213bd3d04dae9280f8d0c5
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() and
read_unlock_irqrestore() on ni->size_lock across the NTFS iomap read,
buffered write, direct I/O, and bio completion paths.

Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4d..1180b5d2a3e46 100644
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
Does taking ni->size_lock with read_lock_irqsave() here, and in
ntfs_iomap_put_folio_non_resident() and ntfs_read_iomap_begin_non_resident(=
),
add unnecessary contention and cacheline bouncing on the I/O hot paths?

ntfs_iomap_read_end_io() runs on every buffered read bio completion, and
ntfs_iomap_put_folio_non_resident() runs on every order-0 folio during
buffered writes.  Each read_lock_irqsave() / read_unlock_irqrestore() pair
masks local IRQs and does two atomic read-modify-writes on qrwlock.

Because size_lock sits at offset 0 of struct ntfs_inode (embedded at offset
0 of cacheline-aligned struct big_ntfs_inode), it shares cacheline 0 with
hot read-mostly fields such as state, mft_no, vol, and type.  Even with no
writers, every reader dirties and bounces cacheline 0 across CPUs.

Since these readers only snapshot the single s64 ni->initialized_size, could
a lockless helper modeled on i_size_read() (READ_ONCE() or
smp_load_acquire() on 64-bit, seqcount on 32-bit SMP) avoid the IRQ masking,
atomic operations, and cacheline bouncing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223100034.2087=
236-1-zenghongling@kylinos.cn?part=3D1
