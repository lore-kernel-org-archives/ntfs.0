Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805704;
	b=qbH4x67aXPfZMkGP38ic8slDGw9+6XyGPjWR3UAJ0X3e0AH1Ylaj73p0ooAf2jf82g+2
	 9ccWdmbNH7ZbBQN4ibsfGFw6Gv6D9+aGM9sjzI2GhzJcpD1oWpiHF5UZg9aSJpOtV1X37
	 4iiI1drD390D/fAk8uxXIxI6xbUknAcsy0gMfhoh9404DBzZpo8AqivzK25Ah6rBv8v4m
	 5avN+5UkKls5zOQ6i/mIxBVou5xwZmt3OuysniDNFRp3xMKPkEsDVAo7GWsLgLbXduPzX
	 UiEeYQOXBwbc3lfItQuRtZKxjEzqDcksJNYu3RrKvJVe19nH29rNhc/AQxptzR+cUIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DPHde/0t27a6adgVprNV8AG8mAeaQqRbhHHIyUweXHY=;
	b=D2fBGhmZwk5B2znEEYJh7TGLMpiKZPYRkNJ1w/Y4ildxftgarrQW31dZxLFMhHyJ/quO
	 KXG5jUAS4ro7QKiIlgqHs1/km94RWyRHANfrpNaJiZ7ZqLzQJsvzf7DXPBVN+O6gxiolT
	 YKi6UOm3Pxx3aAoOQYRcppB0WHfP9zyd7MugCuh3qCbTaUE6rVNtbD29fmpRmSPmPlAv6
	 ccVCI722oxBQ2cYCdMwzC8d/RAk0wpJ1X1dbi+vPeupASz0sCI19TdtY6KW+f0eoEv/Ti
	 mvWG7+maviW8fVo4In2rgvzJTpK9r0Bgox3NMb096Pj0Zde+CUz+TcTs0BgbFDZ1YRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6Qmmtnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3920F606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 12:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6Qmmtnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68D31F000C4;
	Fri,  1 Jan 2027 12:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798805703;
	bh=DPHde/0t27a6adgVprNV8AG8mAeaQqRbhHHIyUweXHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6QmmtnkEifujBoTj+twzAIkNLEZNprVM+TPaj1lmPTjDHREoSE9khojunUv2mgQy
	 S0s1ixUJO4Z1NZ1hvFFikIU8bfS5F4B3dR2qLYJgv8DSXQFpkDH1hilBBECJ+a2dz9
	 CEe+8R0YIpdGB5sY7vRWSnupqKjn6c0g6VeWZmg51ulqAaQMwlotYO5p6GEjRveLuy
	 KcqqskV8wnQ7AJdKMvO3+UvGzpUZwxvmzE4NGT9pUdNyCVBCVbTY7VwhNnwR5JK7DK
	 yjQ4Xdlb5HD/uK+HwOIpBwEtxWrO78j4HapINZUuhIIAHnovc4JZyPwz9zPJLveaki
	 sdLJdRVfjerhQ==
Message-ID: <sashiko-outbox-294700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/10] ntfs: invalidate the page cache before
 fallocate changes the extents
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101103427.3388463-10-baolin.liu@linux.dev>
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
 <20270101103427.3388463-10-baolin.liu@linux.dev>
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
Date: Fri, 01 Jan 2027 12:15:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: late resident checks in fallocate cause wrong errno and
  strip privs
--

commit f4045a8f19daba93baee644f39b659925b250498
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: invalidate the page cache before fallocate changes the extents

This commit replaces truncate_pagecache() with
invalidate_inode_pages2_range() in ntfs fallocate operations for
non-resident attributes and rejects resident attributes in
ntfs_collapse_range() and ntfs_insert_range() with -EOPNOTSUPP.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 8d9ab35ed4432..2df7efdf54c00 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1701,6 +1744,12 @@ static int ntfs_collapse_range(struct ntfs_inode *=
ni, loff_t offset, loff_t len)
>  	loff_t offset_down =3D round_down(offset,
>  			max_t(unsigned long, vol->cluster_size, PAGE_SIZE));
> =20
> +	/* Only a non-resident attribute has extents to collapse. */
> +	if (!NInoNonResident(ni)) {
> +		err =3D -EOPNOTSUPP;
> +		goto out;
> +	}

[Severity: Medium]
Should the !NInoNonResident(ni) check live in ntfs_check_fallocate() instead
of ntfs_collapse_range() and ntfs_insert_range()?

ntfs_fallocate() calls ntfs_check_fallocate() first.  For collapse range, it
rounds ni->allocated_size down to vol->cluster_size and returns -EINVAL when
offset >=3D size.  On volumes with cluster_size >=3D mft_record_size, every
resident attribute rounds to 0, so this -EOPNOTSUPP check is never reached.

Conversely, for FALLOC_FL_INSERT_RANGE at offset 0 on a non-empty resident
named stream, ntfs_check_fallocate() succeeds.  ntfs_fallocate() then calls
file_remove_privs() and strips privileges before ntfs_insert_range() rejects
the operation with -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101103427.3388=
463-1-baolin.liu@linux.dev?part=3D9
