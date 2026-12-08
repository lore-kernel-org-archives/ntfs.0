Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704518;
	b=1bYXQM5Yhg1+Cco94q5zD22QgzcWCHpajzOFG2tOVrUoIioilNspgN03x7iz1+OTkk6L
	 Vr3PCJMdji7uc9kOSm7sAIDc48XLe+0+pJrpc/GnxZQk9VbhLhVrQ6Hoay2vx32f5cdLZ
	 c9GsOECmoeWC83SNlDla4C1ATr/Y59OWrKnRKhLY0oDppxXUg0D+yzGOI4vQXK0MLzUNY
	 zwDdatH6OAd4yv1hjMsR6wDNyxFkY1abHQTC/w8xeIWd5iAz87kkDQrL48Xgo97grQTnt
	 sZ6+vJZoeZk06LKgPA65hzVnsAMZ/cABynVK/57/oSR6IBm8+CKpcQKYRdEMnYJdcUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kf/vxfc4h1Ua8YxeJLbywvSIX0KXcmB9yQn+u9vFmZQ=;
	b=zvdsMQbYeIVu6YdJ18PYelwXKFFMda6xfaUFd8I91RL9BzC7xnWF0d2RsMSWfOemGJRx
	 /r0wuP15dNIYRWMW8Mt4Zd71v3tBBJrokISyqM4/S5U8UkzkpaBKDR4CtwYejlKJVNdbW
	 +O+nKmOTRDEIcGmamx8UazpzrVUyuvnSOLGnZpqDiSpcyP6OxwkwKK8AacLA+Tzo8QPwi
	 y1Rz+NLJ+3OZfgQV7sYixBvLC6rxhWhPHKbjyf73CAk0Lp6nRjPZXFKPNWGhXcuYbYw14
	 LTiy9QLY8TWL6GVyAoZ1MvnOs2hqojVox3SnqYH7iskfeB2JujuDooywCuz7wVIIQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=om5AMtv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC78606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=om5AMtv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAEAD1F0092B;
	Tue,  8 Dec 2026 04:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704517;
	bh=kf/vxfc4h1Ua8YxeJLbywvSIX0KXcmB9yQn+u9vFmZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=om5AMtv8ToHllP2Rj1ocpgZLmBXhmnBF7Mf4Dut2TbC2M3DwxDZDMQLOy1xQslt0H
	 kltzB4uH0c8eyC70SXRF/OtsNXFrVJUhG2m70Yt05UXW4YMZ6NVNEkIdCAlQqqxL9x
	 B06rsyj3V5cTT8LGpEMvSlANM+1rQEZj0WoBTVuXwL87VhFoM5j9fs82H0lnwMCSDB
	 zFqJxZJvsnH22yTIK/z7xNGzQ3W6dhfE46uaLm6EOQuhk210oFjWKxuBo6igQfIyid
	 jrh71kuoNuBg5m67s2XaTm1XtjCztDHsvp+ASaDTHq4cMI4w/eSyNW7jVee2CbDYbF
	 xAmqiL9LkqxFA==
Message-ID: <sashiko-outbox-255750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/16] ntfs: zero the rest of a new cluster after a
 short buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-10-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-10-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 04:35:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ntfs: ntfs_dirty_cluster_tail() zeroes mmap writes on stale
  writable PTE
--

commit f24f30177e1a540c1c5cb9517738a95411ac9562
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the rest of a new cluster after a short buffered write

This commit marks buffered-write mappings converted from holes and, on a
short copy, zeroes or dirties the unwritten tail of the cluster where the
copy stopped before punching out unused delalloc clusters.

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
Can ntfs_zero_range_unkillable() overwrite valid shared-mmap writes in
[start, end) while the cluster is still LCN_DELALLOC?

When vol->cluster_size < PAGE_SIZE (for example 1 KiB clusters on 4 KiB
pages, or 4 KiB clusters on 16 KiB/64 KiB pages), a partial old-EOF page
can keep a stale writable PTE across an extending write:

CPU0 (buffered write)             CPU1 (MAP_SHARED)
                                  write byte 0 (i_size =3D=3D 1024)
                                    iomap_page_mkwrite() -> maps VCN 0,
                                    installs writable PTE for [0, 4096)
pwrite() at 3072
  ntfs_expand_for_write()
    i_size_write(3073)
    (no ntfs_pagecache_extend())
pwrite() [1024, 2048) (short)
  VCN 1: LCN_HOLE -> LCN_DELALLOC
  copy [1024, 1536), unlock folio
  fault on user buffer
                                  store to [1536, 2048) via stale PTE
                                    (no page_mkwrite, VCN 1 still DELALLOC)
  ntfs_write_delalloc_release()
    ntfs_dirty_cluster_tail()
      ntfs_pos_is_delalloc() =3D=3D true
      ntfs_zero_range_unkillable()  <-- zeroes [1536, 2048)

ntfs_expand_for_write() advances i_size without unmapping or
write-protecting the partial old-EOF page.  truncate_pagecache_range() in
__ntfs_extend_initialized_size() rounds its mid-page start up to
PAGE_SIZE, and iomap_write_iter() skips pagecache_isize_extended().

Because the PTE is already writable, the store to [1536, 2048) bypasses
ntfs_filemap_page_mkwrite() and filemap_invalidate_lock_shared(), leaving
VCN 1 as LCN_DELALLOC.  ntfs_dirty_cluster_tail() then zeroes [1536, 2048)
and dirties those blocks for writeback, silently corrupting the mmap data.

Calling ntfs_pagecache_extend() under filemap_invalidate_lock when
ntfs_expand_for_write() extends i_size (matching ntfs_setattr_size() and
ntfs_fallocate()) would close the stale writable PTE window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D10
