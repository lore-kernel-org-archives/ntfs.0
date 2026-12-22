Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920511;
	b=HB9q2MxAqM+yk0Pp2tF67mq3tOk+hLdi9GcJU4UVaiDvvkbI1Gtug9AVO0bP8w3vuKv2
	 K/DPtOI+E31JUTekagt9eieS/5W/sGLC4jsSlZWBET+yx4bnoFFdUJolsse2C3CsMkP1/
	 nr8xWVNaSBDfokcPzYE+hgibdHVMzWU0ANJc0MiRq7yUw1b5dv5wEvZBYm5gV6CmvU6oX
	 SwzsAwFSKPMfXJnsGlsK7non+q31ux0bHrVuDrUvvQzOyA/ge4EpMzL64jCBAhQaYZ3UX
	 B50FggV36nwvKKBownr/qRhv0lwNAKOIEvoxlirpIibferaggkHarzA2ccKHVA3EdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pXRyh85kMLDutlZBqth8cMX0gZ/aezAmy23DSKzXqvw=;
	b=WF+fmWYjvoi3v3XHGa0UUiAsw6dzX7sX3Jvm+5FmX72i8xZzpQiiQE/bJb49yDD/n1bd
	 agUGaIIMzjt2ZZb8oeaY1cmR8ECShch0GcCqWW/3HulGDMCbwxIimsgNg9LEFHJE3wybU
	 Y0p3SQOdU95aaaM5Yq/p2PHvWfgIQF5S2Ramf87pn6FlmLeWG1ePthnnoL9DptwQnIGm9
	 nVp0vYVVHST9+9+zAdaYUK+Ir31ljiir37M9DtbpnFq1rAkV+bU9Nw+hNSJAEHvOU3N7F
	 MlJHlh9PEpkI4BRkuAZkS8YezLub8JznUCZmCD5yxXC+PCcnUZ9lYBdSOfsMfET9EEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkHG8q71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C92606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 06:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkHG8q71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7641A1F000D9;
	Tue, 22 Dec 2026 06:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920510;
	bh=pXRyh85kMLDutlZBqth8cMX0gZ/aezAmy23DSKzXqvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bkHG8q71KXdpthhhUxwlWvvNeKAFVzSDktOEmBcZ+IO0KfknW43fbW+/Z2ZFBrb37
	 jjv+aecejjZ+c15LoC7KxnBKysW6b0qYpVs2wa3QfLD6AaQ/d1rEhtjSuQiFZYYp3S
	 kSXU77wapys01Sx+mwnWYeAU7GLrNoCsOdweCkHT0R62GyFrrng8uFBu/ycq5/p8E8
	 9EiN9IY4F6WmTAt1gGWOxZy5uDXlIu2JtTrza3qIXuwHkCP9DvSVM38jl7zf1I+Kup
	 05YvA64fHgqu4YGxH7bpFeAIjX/J0w+KHqcKMRGxO0FbmkCStPD1AAJ6+Ge63hVHJl
	 IiXT5HT8HMg0g==
Message-ID: <sashiko-outbox-283854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222060504.1385651-3-zenghongling@kylinos.cn>
References: <20261222060504.1385651-1-zenghongling@kylinos.cn>
 <20261222060504.1385651-3-zenghongling@kylinos.cn>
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
Date: Tue, 22 Dec 2026 06:21:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path irqsave rwlock on size_lock bounces cacheline
  0 in iomap/bio
--

commit def653ca0eb3b8e185ced19c58426e7e8cb4e6e2
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() on
ni->size_lock across the ntfs iomap read, write, and bio completion paths,
snapshotting the value so each decision uses a single boundary.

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
Can taking read_lock_irqsave(&ni->size_lock, ...) here and in the other
hot iomap paths regress multi-CPU throughput?

Queued rwlock readers mask interrupts and do two atomic updates on
lock->cnts, taking exclusive cacheline ownership even with no writers.
Since size_lock shares the first cacheline of struct ntfs_inode with hot
read-mostly fields (state, flags, vol), concurrent readers bounce it.

The same irqsave rwlock is added to ntfs_read_iomap_begin_non_resident()
on every extent lookup and to ntfs_iomap_put_folio_non_resident() on every
4 KiB folio during buffered writes, since ntfs does not enable large
folios.

Since these paths only read ni->initialized_size, could a lockless reader
modeled on i_size_read()/i_size_write() (smp_load_acquire() on 64-bit and
a seqcount on 32-bit, with writers still holding size_lock) give tear-free
snapshots without interrupt masking or cacheline bouncing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222060504.1385=
651-1-zenghongling@kylinos.cn?part=3D2
