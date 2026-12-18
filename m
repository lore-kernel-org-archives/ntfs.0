Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582533;
	b=JG4CNx26rAPw1ZGij1qW6P5EM3dc1MQMh+Tefw1LiBViej+U5+XzTSYjFW9hThgCoAuC
	 pe6hpTA2DDWUtc2QuL5h6H+zAcc33DcqxF8B63KxXlG8Cbj9Zf083DH4UmUfjKGEf0B6x
	 GQVP4geRZixvuCh8dN0HQg/aVzeF3YU0YTsIQx5ypY+E5Znchc2XJZUO8bmTlSbNVYprx
	 Va+ul1+7K/HzpuH1uP6nJcGeN1yjDqVIWwlJSzhaTbBEA92nA2C/G2weAJ5boLKDqpSyR
	 KoW2AYMPIe1/7oy1iCFsdaEFhj4vFCCYfAQggrI0sMaRO+SF0t0X+wTSJPPisOa9bGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jKXURxHiomDSzKSSjmqfoT47BPTBK6FkZ8y0/Usi+Tc=;
	b=uN7VObgSrMg96a7yAmfPS/W9tumTElcFwpT6rn/MjVfQMRFetwgrlf7jo+tzuGsdIoj6
	 jNLsHCL5LsJE4/sPO/oFpsdrGnJEBuEqyZSlv9rnJJ/AQzuzUvOK5dcYgIoLbbiHQCcUs
	 ClX2lJ+kqWNvinCxbR3rn7U6Pt7Y6HP/6ROzB0TjHqJrW7DjnhF3XnS//1RtVJRcuFTTZ
	 oXftJHpdZPWFSjVcM3cu2FdrJIpaU6T4BX+EHXeOL/KIkVXBn+HPnIPZm7mmjO2zyrHCx
	 UTEwgXg3JiAE2M5aQMIwAQVrCVjQxummID1XX1nqXxkWD25JH0IeRrjUmeG2wpeCNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCqgYiU3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00E3606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCqgYiU3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F96B1F000D9;
	Fri, 18 Dec 2026 08:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582533;
	bh=jKXURxHiomDSzKSSjmqfoT47BPTBK6FkZ8y0/Usi+Tc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCqgYiU3ryjWrMOzrUWqFwlx8djd5OBxqe+zo8P8fKT80YpM5BjBsi/X7p+ZQL/1r
	 8wqYbpr/kcUAziHBY+JR8pzKj25I5R5rciripEbZQ0+q3h0ktWiEIxAjRN8M6FgLeq
	 BLVkI7RhV/L0CJOUtQL+86AuDQhuOb3OpC/zLwERHsLEsSz/h3pApKlZl1ktrLuqVu
	 fEmxgMyb+MFBjkmqnOn7LVOqtCC19kGJUY6hF7MD9wtyiLRbmfETo6sp+NhuMh7hoY
	 bPXXVuAGcVeG2smVYQzUoKa4mwYYMNuJWYQdm5/GVqw6UmNBxg8a1XYgsTpZtbTKxf
	 EesfQ4m7vJuYg==
Message-ID: <sashiko-outbox-276995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218080422.2282795-3-zenghongling@kylinos.cn>
References: <20261218080422.2282795-1-zenghongling@kylinos.cn>
 <20261218080422.2282795-3-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 08:28:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_iomap_read_end_io() rwlock bounces inode cacheline
  0
- [Medium] ntfs: per-folio size_lock rwlock overhead in
  ntfs_iomap_put_folio_non_resident()
--

commit be71890b56fd16ab07b4b05eaec775384859b527
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit takes ni->size_lock with read_lock_irqsave() when snapshotting
ni->initialized_size in the NTFS iomap read, write, put_folio, and bio
completion paths.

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

[Severity: Medium]
Can taking ni->size_lock here bounce cacheline 0 of struct ntfs_inode on
concurrent reads?

With qrwlock, read_lock_irqsave() and read_unlock_irqrestore() mask
interrupts and perform two locked atomic RMWs per read bio completion.
Because size_lock sits at offset 0 alongside hot read-mostly fields,
concurrent multi-queue completions on a shared file will bounce that line.

ntfs_read_iomap_begin_non_resident() adds the same lock per mapped extent,
even when need_unwritten is false and IOMAP_ZERO is set.  An
i_size_read()-style lockless reader (READ_ONCE/smp_load_acquire on 64-bit,
seqcount_t on 32-bit) would avoid masking interrupts and dirtying the line.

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
> =20
>  	if (init >=3D start_down && init <=3D end_up) {
>  		if (init < pos) {

[Severity: Medium]
Does acquiring ni->size_lock here regress buffered write throughput on
non-resident files?

iomap_write_iter() calls __iomap_put_folio() once per folio, and fs/ntfs
does not enable large folios.  Every 4 KiB page written or zeroed via
iomap_zero_range() will now mask interrupts and execute two locked atomic
RMWs on ni->size_lock (256 cycles per MiB) just to read a 64-bit scalar.

Because size_lock shares cacheline 0 of struct ntfs_inode with hot
read-mostly fields, this also bounces cacheline 0 against concurrent
readers and bio completions.  Using an i_size_read()-style lockless reader
would avoid per-folio interrupt masking and atomic RMWs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080422.2282=
795-1-zenghongling@kylinos.cn?part=3D2
