Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999520;
	b=ubE+GytlY09P8zPEjP/zeStqRU51IWAPcvlbej938Eul6XIgvQF9Xryt1JTXQt2Znrnx
	 MCM9woVYNZwCs5aVL+QglpGo8pgUlQN/uqZCl0fgtKIIKhdzkOcdxcb1pXKDF675pp2Dn
	 lOwcskjjyYUu9jyn8hmlEli+894qL9zI6m1LHybl/P8clP9IGX2EZYzd2fc6eE1e5Bwi1
	 zWudytvIuEzlc3Ofg01xnk6qPLtGvING4l9ur2sGaPFqoZh6s0UsekCKVk25AlQ8MD/Ii
	 BOgh7041et0K3oBFBUl5Nzl1tvuYdIMp6kDmpM6PQzmJz45LOhXHMttwlMzZh1ZA5gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XIecxpMSzLNbvFuOlrf8virxrZXKLwhggt8yPbk6S+4=;
	b=iIYI+PZwc3N4Q5KYH92RyMzA1icQcx+AiJ+fdQAfptsBpLdoopWwHwE1n51SjZTiTifO
	 S9n+TPgfNGsWFB7U11E0ts5cTynqyPZjOoO6a8hCrRNGcKKRcqA7Fu7SPI+r6XvI0cABL
	 j4UzTze3rpmaQcYxr9o511JZfGD4HX61nhxqT7ykhTw6NAIAlB7ZEf8/O4DMkP+qO8l86
	 LzzYUTT5YoOvPq4Z9Ndj9LRjtcKo3JG1sctQffeYCAE5GHiU722DTovTZ0Y37x/LGLJ5+
	 +Ia8Wr06exdSEy9Xh+CyT+NFFH9RLKuMVl1KluWrl9MTPM+SxJafDnWjsQeIffJsvpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8Io41EV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013EE606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 04:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8Io41EV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5E81F000D9;
	Wed, 23 Dec 2026 04:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999519;
	bh=XIecxpMSzLNbvFuOlrf8virxrZXKLwhggt8yPbk6S+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8Io41EVCQtzCYbOUHK3SGXMQBlPGzczHmidhdRaJWk4nqtg+hrgmJwxOfv3+r0Zp
	 854ms+H4EuUkEuBkruPQkcIAfFLibW4DhRL0rNUMqz6SmbhVtqOBUguU7e6nljcQPH
	 BiurkpzCB/LrLaI7KPhmMe+gvnDDvnxM0SNC3qz4xT9ciHGuGwkzI5aLypRKNS4kGP
	 ZEXnpITQylEVnb44TARg7z4Nr5gtM753v0G8IpTeE3jKp3BTWjc+0WCNKYSa6k2VOB
	 0xN52ECghaOYCchmOyx3El+UX9iD/RVix1XjCys5Jp+2ZQcOBUWOnUF+4ntCkLVjaY
	 aV7w83s+Vpq0g==
Message-ID: <sashiko-outbox-285468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223040018.1875121-3-zenghongling@kylinos.cn>
References: <20261223040018.1875121-1-zenghongling@kylinos.cn>
 <20261223040018.1875121-3-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 04:18:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path irqsave rwlock on size_lock bounces cacheline
  0 in iomap/bio
--

commit 645021df65d3ee8726050da924c4d2f2efa66086
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit acquires ni->size_lock around reads of ni->initialized_size in
the NTFS iomap and read bio completion paths so each decision observes a
single snapshot of initialized_size.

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

[Severity: Medium]
Will taking read_lock_irqsave() on ni->size_lock here, in
ntfs_iomap_put_folio_non_resident(), and in
ntfs_read_iomap_begin_non_resident() regress multi-CPU I/O scalability?

Queued rwlocks perform atomic updates on lock->cnts on both read lock and
unlock even with no writers, forcing exclusive cacheline ownership and
saving and restoring interrupts.

In struct ntfs_inode, size_lock sits at offset 0 in the same cacheline as
read-mostly fields such as state, flags, mft_no, vol, type, and name, so
concurrent readers and bio completions will bounce that cacheline across
CPUs.

Because NTFS does not enable large folios, ntfs_iomap_put_folio_non_residen=
t()
hits this lock on every 4 KiB folio during buffered writes, and
ntfs_read_iomap_begin_non_resident() takes it on every allocated extent
lookup, including IOMAP_ZERO where initialized_size is unused.

Since these paths only read the single 64-bit ni->initialized_size, could
this use a lockless snapshot helper modeled on i_size_read()/i_size_write()
instead, keeping size_lock for writers?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223040018.1875=
121-1-zenghongling@kylinos.cn?part=3D2
