Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842921;
	b=liC2RhWauVryHi/3cScpx5x8QnduTIJrHwyC1RRuxCH+KvocGuZYz4WdesZoLHsM7wxI
	 79PW8ji5q5Ep8HHS+nf8rJ8NpQ2xdTp/6kHobFTJJicUFgJ+O+U6hgEp3+VrcGM5NICad
	 bgxFBSFnYtx8l9+NO4Rthl/yigLUsPqf/Xu35bzo5NS2aFuHGuD7W0vOy1oGcRkCBckqf
	 2083fBd1V0T2Jp5cPyMn2uhSCRF8g1CaAY1F6ivnl+Rj6ra2Pqh6oVGxRlYWXhAIlHOUg
	 /7G9gU8XBL/zvFbrKN8qvpFy6mg6aQP1lqGcX8PdQm36gUE2bMfay++siAB4z5QK8yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B2o4Jq+c6mBm3TtfIjfi0dLMOohev2p/jTzhQosSmMw=;
	b=N1jka14S2yy+f0coL5RxZqYi9MCNwWQCdAX7fKGPL5uhkNQmtmzLECC5GpEWva/8mVjV
	 bSQYFhbSzAKnxW3x8E4mybmUEFkI0Ww+23+tlX9V6zoEeFQKy5AjdeWj3lDK0dwlPkizX
	 dAlks3GbVJzwXma+ynuJD+p6EYMM8EjZaa0uRDiBrrc44VXCrAYn2C8Nm2WgtJ45IZjaV
	 ygJVnU2Oy3hdPLAzMmtDDtSjbv8qabQJAR4dzkDd7jgri3bRI8lHdUo92ldCcksPsHqRx
	 1fx7b0f5QHvCQzK8A/9uTqk6c7/S4wTUZnjWWjc8k68MhLPfKAj5SRhy5f6oDHm4K+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHSwrQwN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E41606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHSwrQwN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813C01F000D9;
	Mon, 21 Dec 2026 08:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842921;
	bh=B2o4Jq+c6mBm3TtfIjfi0dLMOohev2p/jTzhQosSmMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bHSwrQwNLzLuOMnh4YfVG7CPQnXguypF+48WNcBuvNvDWhhKBykIPn+v4AYjWD5q2
	 5Dmv81x2NkRsGeYzo5CGAHdl5gPJlbfXA/wirfcLonRAp8IrVLBhalISURaywxy3s3
	 YR9lJrPr4h8tnaSYZFl5hmH0r0AaFRo6YmD3BoiMYOZnQtVpyKPjc/+7hO24dC2zDm
	 vk0afUa8EsAEV7Jv3u//TA2a2e/ITKlAUGcX2ztm68CsQ4qVsLNxoH0fJJq4JazJN8
	 i49MexeZbcQxhkR7hOp/yI6sv9Gy18iR2PYXfzqe79BHgdxjcYMscNaKEMYJY7Jv2H
	 HqS5tQ8tE237w==
Message-ID: <sashiko-outbox-281266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221083243.603671-3-zenghongling@kylinos.cn>
References: <20261221083243.603671-1-zenghongling@kylinos.cn>
 <20261221083243.603671-3-zenghongling@kylinos.cn>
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
Date: Mon, 21 Dec 2026 08:48:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path irqsave rwlock on size_lock bounces cacheline
  0 in iomap/bio
--

commit 3f9188a55c0932410468b0cc8db09fa9ebde51a5
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() and
read_unlock_irqrestore() on ni->size_lock across the NTFS iomap read, write,
folio, and bio completion paths.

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
Does taking ni->size_lock with read_lock_irqsave() on these hot I/O paths
cause a scalability regression from cacheline bouncing?

Even with no writers, queued_read_lock() and queued_read_unlock() execute
atomic updates on lock->cnts along with IRQ masking.  Because size_lock sits
at offset 0 of struct ntfs_inode, it shares cacheline 0 with hot read-mostly
fields such as state, flags, mft_no, count, and vol.

Under concurrent I/O, this bounces cacheline 0 across CPUs on every read bio
completion in ntfs_iomap_read_end_io(), every buffered-write folio in
ntfs_iomap_put_folio_non_resident(), and every extent lookup in
ntfs_read_iomap_begin_non_resident().

Since each of these sites only reads the single scalar ni->initialized_size,
a lockless accessor modeled on i_size_read()/i_size_write()
(smp_load_acquire()/smp_store_release() on 64-bit, seqcount_t on 32-bit SMP)
would avoid reader-side atomic updates, IRQ masking, and cacheline bouncing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221083243.6036=
71-1-zenghongling@kylinos.cn?part=3D2
