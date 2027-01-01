Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805698;
	b=43KokiXiFgpeloF3OHcW6dsxYHwi7b6jHsRv3GAVeGLHjexM/7RbYnjgGMmuo9jCk4gr
	 1nUCuINK2upven1s24XCc/jW0IWVn5q2XVWq9zkEGIf8HPfPyDULgdnDDYCSPnoSZMJM0
	 UbqWaQmJbaVEP5XbptWLKAipZ2zep0DX1USHfUg+dVZASG5ph259dp84U+ujJzA6Ttav+
	 tC6fW7UgDvZNVUNVZhNhSaJEcpB/hO++wUHVjVjwwcsH9Ej7qtyB7N6vuL6m6Zp6n56k/
	 RqHpy1Q8YB7LGljm1FdlssA+wF8i5L4AQXCqJ1l1+6j7Mki3Av1IAt+wPUJReuXaNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h8Ob2QYmRZvRUKUgT8NafNry4HzDzs7+54QYRaZDu8U=;
	b=swR+5tPFzmpdvmfCI9gZXi9SD/77RJu/C+unpv6K11t0CJhh3L6qzKz//gmbvUFTKMc4
	 y2ypQi+eYMYXmdjXY9zjRyu0YW3V8VPwrIQr47tnxstSOGY4Nstgkj7dDTI3TXJprt8Cy
	 i8WR7Pbv9fgAsdLWEOKtEFdVncKJqjdd9qazqwHCfilnEhxhJET0EGSk5YAp0UGciYuQ+
	 Dw8/DrSDZdVhaBJC+MPC9AI9k2Klwofo+j2r+DWkH9qEQTTeR6eRc0IK070BWaLDqwvR6
	 FINAylR9OhuS4Kzmb1o9R+GNxdj9XhmFbjwlumvfKPFLBZd3+01cnOp0fuaxsrH/gxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8r6jT4g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F42B606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 12:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P8r6jT4g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ACB91F000C4;
	Fri,  1 Jan 2027 12:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798805698;
	bh=h8Ob2QYmRZvRUKUgT8NafNry4HzDzs7+54QYRaZDu8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P8r6jT4gIPCe7dxIACX/jTG/8Zbq+uaUCYSkEOTH4A9x2Muq+CQlkvbr8PJgW12CA
	 4x+Y/1FI+FVBIoKLidvmVpKyVbnBK4O31A7zWAq8A8HgvQmJn/SeijGIPdWpCVtu8a
	 0oKg4Wa3Zn7Sgr3UAV1rgWc/p5MNd7A6PVfNKlBIWs6MdX382/EvuNnTuqArAX8EdI
	 YmSvu3ARhLmNzzIbJVQAnyEbog81sJxaRrVnL9vh89EFcgINT/oDbTRH9lXloEsQao
	 vjH3rpLmsi6Tep/Z4pJC8M6r73g26qY05NIzDSXvSdP+R+dLrK7vNeH+WP+ueLzs1o
	 MDEzlqYoiotbA==
Message-ID: <sashiko-outbox-294699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/10] ntfs: enable large folios for ordinary files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101103427.3388463-11-baolin.liu@linux.dev>
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
 <20270101103427.3388463-11-baolin.liu@linux.dev>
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
Date: Fri, 01 Jan 2027 12:14:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: large folio read amplification in
  ntfs_iomap_read_folio_range()
--

commit 7eb680cf090883489c26dd07a3406f564396e0e1
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable large folios for ordinary files

This commit enables large page-cache folios for ordinary uncompressed NTFS
regular files and moves zeroing of bytes past initialized_size from the
put_folio callback into a new read_folio_range callback.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 1661494e6dd38..ad074c64a7916 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> +static int ntfs_iomap_read_folio_range(const struct iomap_iter *iter,
> +				       struct folio *folio, loff_t pos, size_t len)
>  {
> -	if (NInoNonResident(NTFS_I(inode)))
> -		return ntfs_iomap_put_folio_non_resident(inode, pos,
> -							 len, folio);
> -	folio_unlock(folio);
> -	folio_put(folio);
> +	struct ntfs_inode *ni =3D NTFS_I(iter->inode);
> +	loff_t init =3D ni->initialized_size;
> +	int err;
> +
> +	err =3D iomap_bio_read_folio_range_sync(iter, folio, pos, len);
> +	if (err)
> +		return err;
> +
> +	if (init - pos < (loff_t)len) {
> +		folio_zero_segment(folio,
> +				   offset_in_folio(folio, max(init, pos)),
> +				   offset_in_folio(folio, pos) + len);
> +	}
> +	return 0;
>  }

[Severity: Medium]
Can this submit a multi-megabyte synchronous disk read only to immediately
zero almost all of it?

With large folios enabled, extending an unaligned initialized_size on a
preallocated file via __ntfs_extend_initialized_size() -> iomap_zero_range()
allocates a large folio (up to 2 MiB on 4 KiB x86_64, or 128 MiB on 64 KiB
arm64) over the IOMAP_MAPPED range.

Because the starting offset is unaligned, __iomap_write_begin() calls
ntfs_iomap_read_folio_range() for the whole folio.  It then stalls in
submit_bio_wait() under inode_lock and filemap_invalidate_lock, only for
folio_zero_segment() to zero everything from init onward.

Skipping the read when pos >=3D init, and clamping the read length to
round_up(init, i_blocksize(iter->inode)) - pos when pos < init, would avoid
reading uninitialized blocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101103427.3388=
463-1-baolin.liu@linux.dev?part=3D10
