Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298087;
	b=n1kVNg9crS4M1i+3FuI6YsayJJtzCVBZLaIoNU+uX2tt0A+ep15YcPWd65kSJwV2s1RJ
	 D/Vg8FbTd3rGhySVnzfn59gDXnVMfxPlKSY5AIayvmIz3Vu8gn/NmT9d+lq+iGI2+ybnn
	 3OsSE6sX/GIoCF8L4moJqvdR3MjfEZfGzA1G2HL/H8OkHFCDkU9XLsNbh2LBf3WRHh8Ii
	 KMcX+P21q70fV8JeV+EOVS3Qs92MU857y5vP7rXMp8GWbHvI2UbJYgtGRAtw8Oy5T1rW9
	 NYbNjvH8Cld+7S/10ylprkKfWMMIpoXWUxfinsagrf7AUb8JoiFbkFG6BrLF4s7s+fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fSC2P5aAkieDdZfSG09pu7DqHEzrGiIMRyuJggdDo6A=;
	b=5jeDgtuervyl7MPLo2IACWzTGYbNJoWjqecscv5SK/6wD+5UH3ojX6VPgr0oid9C2bYx
	 S+rm5lHyLqb6tp/xdV7thIu9wxKV3YFPwdt0E7Zc4/+iaYayTYT+G7+G28EPd1yhxtPYc
	 JjRWlpIXT21jIhN43pD7723l/Inn0lpa8VV6XMgiOEEi71LZkikyNqW5ZMMOKeLqicMKe
	 DWV3w0cRr8EKElkkmlSNTJX9/cUj39afNZKgf6TzrDNz0aAoGC+vYHmbhbB0o1QGC/SuF
	 UUiPPMRH3eRqnRzdIFioLARTBdAe50Ppm20zD1xpYVKmqj7eY7T/WL74GSp7nFGwxjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nr3AtuOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC87E606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nr3AtuOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459711F00936;
	Tue, 15 Dec 2026 01:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298087;
	bh=fSC2P5aAkieDdZfSG09pu7DqHEzrGiIMRyuJggdDo6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nr3AtuOGMYWjgPeO2Ckw0+te4zoi6PaZ/hz5SceVdBMG8nO7OUUNynnnMbWA/W9v7
	 byV0gQdmf+XBmiFO/LwJ7RXjBMLtR9N3ggpGYZvxb9Je4JNDj3BF0W7sjiZEQcw5XP
	 eldT+Oi0GROM0qt3JyKUql9QH5US/M3ElQ417Vx+3a5SHuLvWw4qWQNhE1j+Qb6kKS
	 LDPhsIM5k8WKGfVXZmtSdHTkNYdh82KXVnnHSEEGjH0aqzKphserkBygvmcjhr0QJe
	 JauzBxF7CZh+xTDn5KzcaEs+TrKtYD9QbnuW6ZGMJQARLnT2B/g/kZuE6IWbvdO4BF
	 /t8Gxw44krYzA==
Message-ID: <sashiko-outbox-269775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/8] ntfs: read pages past the initialized size of a
 compressed file as zeroes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-3-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
 <20261215-b4-ntfs-compress-fix-v4-3-e1a889d07151@proton.me>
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
Date: Tue, 15 Dec 2026 01:28:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: s64 overflow in data_pages causes pages[] heap OOB write
--

commit be693b6e27508fd014474cb49dc1f649e01a98a3
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: read pages past the initialized size of a compressed file as zeroes

This commit limits ntfs_read_compressed_block() to the smaller of i_size
and initialized_size so pages past initialized_size are zeroed instead of
looked up in the compressed data.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 3de81d92b5327..080bfd5e11185 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -527,6 +527,27 @@ int ntfs_read_compressed_block(struct folio *folio)
>  		return -EIO;
>  	}
> =20
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	i_size =3D i_size_read(VFS_I(ni));
> +	initialized_size =3D ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	/*
> +	 * Data past the initialized size reads as zeroes and need not be on
> +	 * disk.  A write that extends the file reads the rest of its last
> +	 * compression block after raising i_size, so such pages must read as
> +	 * zeroes rather than be looked for in the compressed data.
> +	 */
> +	data_size =3D min_t(s64, i_size, initialized_size);
> +	data_pages =3D (data_size + PAGE_SIZE - 1) >> PAGE_SHIFT;
> +	/* Is the page fully outside the data? */
> +	if (index >=3D data_pages) {
> +		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
> +		ntfs_debug("Compressed read past the initialized data.");
> +		SetPageUptodate(page);
> +		unlock_page(page);
> +		return 0;
> +	}
> +
>  	pages =3D kmalloc_objs(struct page *, nr_pages, GFP_NOFS);
>  	completed_pages =3D kmalloc_objs(int, nr_pages + 1, GFP_NOFS);
> =20
> @@ -549,24 +570,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>  	 * The remaining pages need to be allocated and inserted into the page
>  	 * cache, alignment guarantees keep all the below much simpler. (-8
>  	 */
> -	read_lock_irqsave(&ni->size_lock, flags);
> -	i_size =3D i_size_read(VFS_I(ni));
> -	initialized_size =3D ni->initialized_size;
> -	read_unlock_irqrestore(&ni->size_lock, flags);
> -	max_page =3D ((i_size + PAGE_SIZE - 1) >> PAGE_SHIFT) -
> -			offset;
> -	/* Is the page fully outside i_size? (truncate in progress) */
> -	if (xpage >=3D max_page) {
> -		kfree(pages);
> -		kfree(completed_pages);
> -		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
> -		ntfs_debug("Compressed read outside i_size - truncated?");
> -		SetPageUptodate(page);
> -		unlock_page(page);
> -		return 0;
> -	}
> -	if (nr_pages < max_page)
> -		max_page =3D nr_pages;
> +	max_page =3D min_t(s64, data_pages - offset, nr_pages);
> =20
>  	for (i =3D 0; i < max_page; i++, offset++) {
>  		if (i !=3D xpage)

[Severity: High]
Can signed overflow in data_pages cause an out-of-bounds write past
pages[]?

When vol->cluster_size < PAGE_SIZE (for example 512-byte clusters on 4 KiB
pages), ntfs_non_resident_sizes_inconsistent() accepts on-disk
initialized_size and data_size up to S64_MAX rounded down to
vol->cluster_size, which exceeds S64_MAX - PAGE_SIZE + 1.

(data_size + PAGE_SIZE - 1) >> PAGE_SHIFT then overflows s64 to a negative
data_pages.  On 64-bit kernels, index >=3D data_pages promotes both operands
to unsigned and bypasses the early return.

min_t(s64, data_pages - offset, nr_pages) then selects the negative
data_pages - offset over nr_pages and truncates it to unsigned int
max_page.  For offset > 0, max_page wraps to a large value (such as
0xfffffffe) and the loop writes past the nr_pages-element pages[] array.

When offset is 0, max_page truncates to 0 instead, skipping both the grab
and cleanup loops and returning -EIO with the folio still locked.

Computing data_pages with DIV_ROUND_UP_ULL((u64)data_size, PAGE_SIZE)
after checking data_size > 0, and clamping with min_t(u64, ...), would
avoid the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-co=
mpress-fix-v4-0-e1a889d07151@proton.me?part=3D3
