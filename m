Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758294;
	b=eTByHTr9rbCxhwK0ZGMw0xXgFWB5iV/9YJr5pQTZmln2pUhFsURLWa2mtkNQLWXwOp/U
	 Xog24jU6CpkOB6KAm591Kpw35ubl6lnDBMDXR7nUQNDapTpCt4zrKOgIFZLf0uqHuP7mu
	 YzEbxAZAxke8ZQIW6o1Q61F8+XEbPqSINQ2QIPfbdv9FwUOzhMtqdksatXv/KGGnULdgV
	 TbaHGuE0FpljC3Q5eno4uBBjztGOKX1RxYAdU710yUZcnLoRPZfWw0zlY7kOQAXezkqCp
	 tTaGVySpy6dYONXtqigln6CXnda2837clZKBPdWwfPDo44Tv+Bw+/BcD21LxPZwhUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BAdArsYkZ40dC8xb94WxURAE1iltFJs7o6OLF+fzEsA=;
	b=cg+S8iyjvYmBM76pPU4H2JFcWiYX3OM9/bO7IA1l4HPjEkEequ33/pR8kgiT9UUrLsBq
	 Xy31ihHAvDXWDrXqiYj3PukEh3QhJnE8hE+tENKnwxvlvqg/d3iNh+3YdnuPGd+A+2qv8
	 zHS3AZVAHMjGFuPmJCE5PJTRl4LazaqZfvk56Qot4CWwwjh12bPb+hyEA81EIezxf52fL
	 RibEGjBV8PkbMYAnJo6iKGlG8Mgs9M0x4ZkOAewGva6Cd9CC4DOvDvLwwM2m+RYNdnvTE
	 dfT5z3T3fESVEI5MRY0U9z12g/Gjk7bt/WcwSqoMdWt3SwJVDGRNGbZzZ2cZrHhQYaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4BDzsTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50CF606A68A
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4BDzsTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0FD1F0092B;
	Tue,  8 Dec 2026 19:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758294;
	bh=BAdArsYkZ40dC8xb94WxURAE1iltFJs7o6OLF+fzEsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4BDzsTQgvTYMvKWdPCfVb5G593ahu4fOht1lLkR/Nr5dYevVRVq4gslz7MSusF/t
	 0s/EejdNmi5iX+tgd9b4rIaEUB513QJ69Mt4oGpbZCVVo6U/4YzemOAjCs8y2JPRCq
	 8+zyx4BXnW5Ubwuruu3ExfHgQQr298hNmIDfAnwWER3nhoVMk7f1pVq9kO9W7eVPvp
	 pOq97AlP83mETeBMEyOjZzKvZg4mR3yINzp5LTou3BwW3QT0p3HQF0KKrFJhQ+I3tF
	 RnkiMT2hGGI4lYFxlnNSrTOh15p1Bj//5hqN5hbAr7r4m0bPjuLHoW95Zm7GVrGNWM
	 ya1NOy5h+H7/g==
Message-ID: <sashiko-outbox-257333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/17] ntfs: zero the rest of a new cluster after a
 short buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-10-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-10-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:31:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: ntfs_dirty_cluster_tail() zeroes mmap writes on stale
  writable PTE
--

commit 23e22c2e1acc72b670f89a0b560d4cd559ca5a7b
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the rest of a new cluster after a short buffered write

This commit tags delalloc mappings created from holes with
NTFS_IOMAP_F_WAS_HOLE and adds ntfs_dirty_cluster_tail() to zero or dirty t=
he
unwritten tail of a cluster when a buffered write stops short.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 112319e19e195..bf8962731bb26 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> +static int ntfs_dirty_cluster_tail(struct inode *inode, loff_t start,
> +				   loff_t end)
> +{
> +	struct folio *folio;
> +	loff_t next;
> +
> +	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
> +	/* [start, end) is part of a single cluster */
> +	if (ntfs_pos_is_delalloc(inode, start))
> +		return ntfs_zero_range_unkillable(inode, start, end - start);

[Severity: High]
Can this zero out valid shared-mmap writes when vol->cluster_size < PAGE_SI=
ZE
(for example 4 KiB clusters on 16 KiB or 64 KiB pages)?

This assumes a cluster still in LCN_DELALLOC cannot hold mmap data because a
write fault would have allocated it.  However, if a folio straddled a mid-p=
age
i_size, an earlier ntfs_filemap_page_mkwrite() -> iomap_page_mkwrite() mapp=
ed
only the clusters up to i_size while installing a writable PTE for the page.

When a sparse write later extends the file via ntfs_expand_for_write(),
i_size advances without calling ntfs_pagecache_extend() (unlike
ntfs_setattr_size() and ntfs_fallocate()).

In __ntfs_extend_initialized_size(), truncate_pagecache_range() rounds
unmap_start up to PAGE_SIZE so the partial folio stays mapped writable, and
iomap_write_iter() skips pagecache_isize_extended() as i_size already moved.

A shared-mmap store into a trailing cluster on that page then bypasses
ntfs_filemap_page_mkwrite() and leaves the cluster as LCN_DELALLOC.  When a
short buffered write stops earlier in that cluster, ntfs_dirty_cluster_tail=
()
zeroes the tail and silently corrupts the mmap data in page cache and on di=
sk.

Calling ntfs_pagecache_extend() under filemap_invalidate_lock when
ntfs_expand_for_write() extends i_size would write-protect the partial page
and close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D10
