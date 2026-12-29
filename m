Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528164;
	b=VXllmP2j5AFBMOwLMyYduhNghH0AOhkQ6B9dVD6qwuVi86MUNTcgLImqG4xvl2hJLaPT
	 SARvg3zYegxwsXi+VU8Cq1LMD36H5c0do6rkSjMwS1K1AKFLg80Y27eDr0q/qY3XgcH2j
	 6XQhvzSaj1bxR80MEF4RbkJYOvvB02/mZ9cL5+UNS33+/ctABTih4tUVR24yYTCXOWCcA
	 z0wDve7+2/MOF41XswUC/MXscShcl/NuPcKKzDG8lwCa4Tc8Ict7zuLFIcs9GQ73N7GH3
	 uuwezueR0HNftFKRakqojVGw6hQXvm1KIYdoVpmJKtSSRnumDH45EaUEEIKpQnxRDdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A5YiTNXsvrEJ4bev5mBWxxFfpskuqObuIYohpxi0p+g=;
	b=tOikpDGKDOdYFAbckeGj/3pM/A/dKUpeBGmHOCqR7OQjE34YmPoZF8PwOH0GfD4PiEVY
	 XFez+L7jCOzkAA5cO19ieIhrMrE9rq/VH2//D7u6it6ceCTdjeIvpwEXC3MSjtgbWia71
	 /51o0jZnwxFpTSoe+jt5wPzFg8a0HcofA6aBqRajDGWipnvAUZ5JYyz4vph5sNhQPGYAy
	 ci4AFPURgDg8W0oViw6MP1F5FqusRcRIT5V8Nj44k2Oi83xI9/GwSGWkrLxFoWonEVHub
	 026JELfWiglH2aVYAaK9Jjcq+6zIBMrg9Msg2dG6tBzfzpHll8NwODHAUUtugJQU2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1YKt4gs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44651606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1YKt4gs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5CA1F000D9;
	Tue, 29 Dec 2026 07:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798528163;
	bh=A5YiTNXsvrEJ4bev5mBWxxFfpskuqObuIYohpxi0p+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b1YKt4gscx3YIpaMRX/a6rTUuwFMLVpGg21Wzk3rIStykqJG4heOYruGPQ5mVoe+v
	 UJv7lkHqCgtDW1NBZHHwTk9vup0MuyfZqOHvpj2K6tr7/vPmI4eGh7kcZqUAoRDqxR
	 S/XJevPJlpM2FM0ww5l6v90+HeVoVpOQOyht/Tu05Ua2ZDIhaqJ3VxUiXb0CvcLRpi
	 yKqss9IVdi1IKSl8qZoCxnwcBeEMgk8i5IQbtByUtUFI9F5FjE6dVprKrGWNkYxT17
	 81UQzh54cXHcWlT08lFLUg+ZC5Hd+ABbNr0kcNwfqtHelpWUu0forDlj/HHzeyPH5M
	 K7yvzuKoX/Lmw==
Message-ID: <sashiko-outbox-291233@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] ntfs: don't reuse a cached writeback mapping
 after a runlist change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229064620.1342428-4-zenghongling@kylinos.cn>
References: <20261229064620.1342428-1-zenghongling@kylinos.cn>
 <20261229064620.1342428-4-zenghongling@kylinos.cn>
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
Date: Tue, 29 Dec 2026 07:09:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: extending writes thrash cached writeback iomap via
  runlist.seq bumps
--

commit f604e397b1ae02f9ba0f86a1b480d189f08559d1
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: don't reuse a cached writeback mapping after a runlist change

This commit adds a change counter to struct runlist, stores it in
iomap->validity_cookie during write mapping, and invalidates the cached
writeback iomap in ntfs_writeback_range() when the counter changes.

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
Can concurrent extending buffered writes thrash the cached writeback iomap
here?

Every extending write into a preallocated hole converts LCN_HOLE clusters to
LCN_DELALLOC in ntfs_write_simple_iomap_begin_non_resident() and calls
ntfs_runlist_install(), bumping runlist.seq.  Appending preallocated space =
at
end of file in ntfs_non_resident_attr_expand() does the same.

Neither operation moves or frees allocated clusters, yet each write
invalidates writeback's cached IOMAP_MAPPED extent.  Each remap enters
ntfs_write_da_iomap_begin_non_resident() -> ntfs_attr_map_cluster(),
contending on mrec_lock and runlist.lock and re-scanning the MFT attribute.

Could ntfs_writeback_range() instead refuse to reuse cached IOMAP_HOLE
mappings, so hole-to-delalloc and append updates do not need to bump
runlist.seq?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229064620.1342=
428-1-zenghongling@kylinos.cn?part=3D3
