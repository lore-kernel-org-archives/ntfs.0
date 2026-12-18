Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565084;
	b=MzrUdMO3YkYXfC5w2gh67VZaWEpFh8C3ame9owcl7mjbuqOVtr5PlXv+fXl73FnNE2h7
	 lHK0m6MD5XFpeU7ua3Gf9XNG5Mlyh16lHlcHqukpu/d+oo9kPxKOpU+pdarIu1MSw67F3
	 gbUNmN0VBOQUeqG2jLoS/8+3WKmgYajniv0lVRGZa/Suf+Ls4zw1J37Qmh90Low0S2GLu
	 Ls3NHmsB6LUrkgyvSHNAHAObiLzOsZdXcqVFfAnfap4wLPRRPPXOo2oMbOKLlSmQquha7
	 EkC1EarRkJcgbD4Aab9V3cswfsnx4fP6QBUK34cxEtpsihsif/gUIbsYkLE9duKOjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VaiwQRW06IpQh97r0ESjqa7JOPM/QzCk1fA2mTDVBEQ=;
	b=TYmgZo992Un1gcNptBJyXaqN2Uc9JEua5fd5eWw+mD8kNMVnbOvXjotsNjMMIFtrLKh2
	 bMAP6DuC9aCqNp4mfpsFVCEHBM0RJgxZsP6BnITn/iqzjWWmxtCZOawgUZepRG4s1y4hm
	 A4bxCE52ulf6Vk7mAwPjvUXErzK6vMXpV1vRbfC4A49lyVQRMLyd4hC2Bjn2d37SkvWKA
	 RJ/0ARIJV7Sw3XpgRM7caaHezcEcmkCFi13y7RnnT7nQcstvL4kCJr2dMcKAKvvqLpEhD
	 2UO1WzSiKGvw1bCxQXeZN4xbi7xNUV+estoR6O0/I3sI15wudahAFgWE3EXq73hI6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNYyCl9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC2A606A31D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 03:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNYyCl9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75BE71F000D9;
	Fri, 18 Dec 2026 03:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797565083;
	bh=VaiwQRW06IpQh97r0ESjqa7JOPM/QzCk1fA2mTDVBEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNYyCl9GVconqCm3HTryVyD7Adtz2a69SX1onA6tJCPzBp5/Trk049t+z4BlKeBFl
	 qpzGceAOLWgPD5taCNMDHyNl5VgXxKpqPi5bmbMc8rLuWR6cP2ypotbigKBJX+lou7
	 3lyVg9gGwWRtFNo0aWqx+v1OzkX/KSV8VYIjlGVHD+4IhhVO+3i8mIraQM6Ui5tU8r
	 qAHMGpjiVck1bfY0jSnKxMdBVNAtIDwcv1OdqKiUKFLDkdBNI5PdA384UqZiIU8APk
	 aaU+YZwrn78T1wNz8VJSH+tAF1XUwGkotBf3XoFiQKgsfF4Q13+5qFYLU5ZSkKA33/
	 wUyeZRq9SuKqA==
Message-ID: <sashiko-outbox-276660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218032125.2106955-3-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
 <20261218032125.2106955-3-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 03:38:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: hot-path size_lock rwlock and cacheline bouncing in
  iomap I/O paths
--

commit c0d3a0921b68e42e65ecdaec104fef453aa3d939
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: read initialized_size under size_lock in the iomap paths

This commit wraps reads of ni->initialized_size in read_lock_irqsave() and
read_unlock_irqrestore() on ni->size_lock across the NTFS iomap read,
buffered write, direct I/O, and bio completion paths.

Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 616a40a7925ab..df6f3869469b9 100644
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
Does taking read_lock_irqsave() on ni->size_lock here introduce avoidable
hot-path overhead and cacheline bouncing?

Because ntfs uses 4 KiB folios, ntfs_iomap_put_folio_non_resident() runs on
every folio during buffered writes and iomap_zero_range(), adding an IRQ
disable/restore and two qrwlock atomic ops per folio.  The same lock is also
added to ntfs_read_iomap_begin_non_resident() and ntfs_iomap_read_end_io().

In struct ntfs_inode, size_lock sits at offset 0 in the same cacheline as
read-mostly fields such as state, flags, mft_no, count, and vol.  The qrwlo=
ck
atomic updates from bio completion CPUs and I/O paths dirty that cacheline
and bounce it against concurrent readers of ni->state and ni->vol.

Separately, in ntfs_write_simple_iomap_begin_non_resident() and
ntfs_write_da_iomap_begin_non_resident(), the first read_lock_irqsave() is
unused when vcn_ofs is non-zero or vol->cluster_size <=3D iomap->length, and
multi-cluster writes with vcn_ofs =3D=3D 0 take a second lock right away.

Since these call sites only need a tear-free snapshot of ni->initialized_si=
ze,
a lockless i_size_read()-style helper (smp_load_acquire() on 64-bit,
seqcount_t on 32-bit SMP) would avoid the IRQ disablement, atomic ops, and
cacheline-0 dirtying.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218032125.2106=
955-1-zenghongling@kylinos.cn?part=3D2
