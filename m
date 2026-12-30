Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616538;
	b=Z4rDFfREOcCxwGUP69JGUNTNw/vTabJshn2WJPl4v56XeCv742rfFweJLXqvV1J1wctS
	 lBq0KobARW3YrP6PrqSARntNmdGuM8XXrXqESLnDrRSDq/GR7Bz9vwb40LZMH8hPmLY4k
	 jAaNhWA/4jc0gPr12pxQb184a08j1xVgVjTex2eXS7h1U7lUtZGtVmTkM3g6O2tJCX72I
	 bTYH42TKJp36wX+QVMM6W7Vug4AYPK2uYE6+IedH/6p5z3GvtAO/V7wwEAsc3B9Pbz2Jm
	 S+bYyYzORpdLxJXPkd907GRJgbw6CmDj1kmCER2AO82yawgukAeiTIrWbJ6Lk6yDr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kvg694Fn+55W+/6USy14K+qa9W3U1sjSoe/rdBUQXlY=;
	b=pZPs1ml/VCABb4Ph5h/SY7RD6gxuFraajNnzdAm/hqQyZi/Cx3ddPaewjfJfozEPia6f
	 9Nm4S9lKr1y9HyLiv/y8fBIU/MDcfXeM73KkGT4ji5PKBB60zN5k3n5yDq5R1AZcaW9Kl
	 J+o5NstSEiqYlYNEapf8YM1rNzF0zCYf6u4i+9AMQfTGUyPBIeFv2jLyokD81wHkZDlZ3
	 +ozYmoi93In65MiRBjKWhsUmJOF9Iouqz8hUD2qIbkeyKgKv6zEJFrvZK821YFLX8xSXo
	 0+X/kzW31B89i0+qKK4G4cf0qtpWdbJdXm1zXdhsWrgzx925TlmjPSmWokUbNPhqOHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkAxrw4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F845606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 07:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkAxrw4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F351D1F000D9;
	Wed, 30 Dec 2026 07:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616538;
	bh=kvg694Fn+55W+/6USy14K+qa9W3U1sjSoe/rdBUQXlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TkAxrw4sgCWhaIhnro3p2cVp4yG5J3Af9Zo8kPT58qF1tT90jIIVjPG1HGY1RYAU0
	 Jqsen2ym83HdrXGEpRcZQ+jCPJ/q7FwP02eL+VWrINEP6H9DOTyX6DSu2YQ1UjHwP5
	 5z1i1SSgPV89PMavDzpToNdXBsEn13TerD0grxZACQGXVN02LaW+9/n1a4rkkA5Q5h
	 uY/hr7pCtnwkzQUIRin5Ov3GjYu+3v7r1KL/vZIkC2v4fL57SZTuCZkZxv1T+U1gQs
	 Gh3rgux6+QbrZkzzz70Y2cqTGE9C9Dj2G6Td+Bx7Fba56P9wtHWlgtlBCYoTltRE0O
	 RuarvdLlgH0zA==
Message-ID: <sashiko-outbox-292438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] ntfs: don't reuse a cached writeback mapping
 after a runlist change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230071430.3255566-4-zenghongling@kylinos.cn>
References: <20261230071430.3255566-1-zenghongling@kylinos.cn>
 <20261230071430.3255566-4-zenghongling@kylinos.cn>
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
Date: Wed, 30 Dec 2026 07:42:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: extending writes thrash cached writeback iomap via
  runlist.seq bumps
--

commit 6402d778aa28236b0cd1e6278a9202d0c276d2b6
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: don't reuse a cached writeback mapping after a runlist change

This commit adds a change counter to struct runlist, records it in
iomap->validity_cookie during writeback mapping, and remaps in
ntfs_writeback_range() whenever the counter changes.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index aa80b8a61ce48..e2194a64ead29 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -858,7 +861,10 @@ DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntfs=
_dio_iomap_begin,
>  static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
>  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
> -	if (offset < wpc->iomap.offset ||
> +	/* A changed runlist means the cached mapping is stale. */
> +	if (wpc->iomap.validity_cookie !=3D
> +			READ_ONCE(NTFS_I(wpc->inode)->runlist.seq) ||
> +	    offset < wpc->iomap.offset ||
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length) {
>  		int error;

[Severity: Medium]
Can concurrent extending buffered writes thrash the cached wpc->iomap here?

Background writeback runs without inode->i_rwsem while a writer appends hol=
es
in ntfs_non_resident_attr_expand() and converts writes from LCN_HOLE to
LCN_DELALLOC in ntfs_write_simple_iomap_begin_non_resident().  Both call
ntfs_runlist_install() and bump ni->runlist.seq without moving mapped runs.

Each bump forces __ntfs_write_iomap_begin() -> ntfs_attr_map_cluster(), whi=
ch
takes mrec_lock and down_write(&ni->runlist.lock) in contention with the
writer, allocates a search context, maps the mft record, and runs
ntfs_attr_lookup() only to return the same mapping.

A shared-lock revalidation fast path in ntfs_writeback_range(), or skipping
runlist.seq invalidation of IOMAP_MAPPED caches on hole appends and
hole-to-delalloc conversions (by not reusing cached IOMAP_HOLE mappings),
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230071430.3255=
566-1-zenghongling@kylinos.cn?part=3D3
