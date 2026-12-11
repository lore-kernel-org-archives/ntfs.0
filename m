Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989721;
	b=MK1cWhgblAAjHCDM0eZ/N/e0GB9zuEkAUOOB7LuzUE4VldOWN1Jz8o+XgN1offQuBYA9
	 cZcjOl3HE0aZ+yvBnJVAa0HnLUDG0z6UCuUEvicrwuLFIyw3li4hXbfLZt6RrwHFgf7J3
	 Gg4lfdD8CR2HCmYMYjM7Jv/Jw2mjJ66Lqrq2bii3qg5pMbMKbBSAQdX1EBrikn+Cl74rp
	 s8xEfmI/4TT1dQvjh6J67C7RhT0OErVZaMwXLR+vs3dwc/AOLEKD6uHgj2dO1VaEKzSui
	 0RR+7wiRiiFcwZkJzB0FHbTF/PgWu9kwCB8zyG/3BNY70DD8hn48+ZxvQEqVA4IK2UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LmqKkzwpLAUq1RJSJvx7gj7uek+HlN28OSjMIspzn/w=;
	b=sRzlIjQAGwjNp0U/fYKrcuMp7ozFXQKaHvnlMnF4TBs1obuFoVito1+iSq7Ae+32o9ai
	 MzXx+cHKaRea7MojGvjRhRq3czptFifjBFjgAYCjw9SMz24/f4Ue0mQYE8lYLqKHbIqMH
	 tcA9oFfdFMvhuWD0RQUutJT/Dv+GHsA+1D5UVpLixF7ZLNdXXO6yeDzOYJYdmahkKnDX/
	 PhttBg0gRzRyekW3dBZ12xfBygDC93k2vBB/+8Bn3wbqvXWXOxXMlDKPf04tKJkpvoKKZ
	 Fa5lvsRddMXAG4pgfR7SJ68m4StZH9a0MqgrIuGmm1NHtC1osIEOsD2DfduAOhqChqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrpaGIFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57CE606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrpaGIFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567EE1F0093B;
	Fri, 11 Dec 2026 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989721;
	bh=LmqKkzwpLAUq1RJSJvx7gj7uek+HlN28OSjMIspzn/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hrpaGIFBX12DlK5HAZnXQ/SAh1/AdRSDYZawtYEVn/Esa4qQe6CxCcI5a6zf6luRk
	 /0ldQMVczjNkgIeffo3KrqOqQsKLHMIVilnNJCs0hhhpZ9la+9mW2pGMvQTSrQo69P
	 DbLfD71GkYJk/osqNIqnY8JmrRGJil4pgppXzP/pvgowte3CT1IlrjiyogjomwN8sT
	 zU2hleTO8gWKEfZMt8DdJNvRnuj4FhT9ZeqerLtDdw3wz2uhy0FUNPdwp9H8cUc/aV
	 /XTq5xCqtCEjMKZua1aWnqeR4QI//zY4PfKpuI21pPVcZ10EPkHVYm1E9+QTj2zZ6K
	 aeTlfOabhY59g==
Message-ID: <sashiko-outbox-263301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/18] ntfs: zero the rest of a new cluster after a
 short buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-10-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-10-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 11:48:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: ntfs_dirty_cluster_tail() zeroes mmap writes on stale
  writable PTE
- [High] ntfs: ntfs_write_delalloc_release() misses tail zeroing on
  0-copy and delalloc
--

commit 50bc70d8209deea1f251a046428d8e74afa9dd79
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the rest of a new cluster after a short buffered write

This commit marks delalloc mappings created from holes with
NTFS_IOMAP_F_WAS_HOLE and, after a short buffered write, zeroes or dirties
the remainder of the last touched cluster in ntfs_write_delalloc_release()
so writeback does not expose stale on-disk data.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index dab827fff0ef0..294241594baaa 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -843,11 +849,94 @@ static void __ntfs_write_delalloc_release(struct in=
ode *inode, loff_t pos,
>  				     ntfs_write_delalloc_punch);
>  }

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
[start, end) when vol->cluster_size < PAGE_SIZE?

When i_size sits at a mid-page cluster boundary (e.g. 4 KiB clusters on a
16 KiB page, or 1 KiB clusters on a 4 KiB page), a shared mmap write to
byte 0 installs a writable PTE for the whole page while iomap_page_mkwrite()
maps only up to i_size.

An extending sparse write then calls ntfs_expand_for_write() ->
ntfs_attr_expand_locked(), which appends LCN_HOLE runs and raises i_size
without unmapping or write-protecting that partial old-EOF page.

Because truncate_pagecache_range() in __ntfs_extend_initialized_size()
rounds unmap_start up to PAGE_SIZE and iomap_write_iter() skips
pagecache_isize_extended() once i_size is already raised, the page keeps
its writable PTE over the new hole cluster.

A short buffered write into that cluster turns it into LCN_DELALLOC and
stops partway through.  A shared-mmap store into the tail through the stale
writable PTE bypasses ntfs_filemap_page_mkwrite() and invalidate_lock,
leaving the cluster as LCN_DELALLOC.

ntfs_dirty_cluster_tail() then sees ntfs_pos_is_delalloc() is true and
zeroes the mmap store in the page cache and on disk.  Calling
ntfs_pagecache_extend() under invalidate_lock in ntfs_expand_for_write(),
as ntfs_setattr_size() and ntfs_fallocate() do, would clear the stale PTE.

[ ... ]

>  static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
>  					loff_t length, ssize_t written,
>  					unsigned int flags, struct iomap *iomap)
>  {
> +	struct ntfs_volume *vol =3D NTFS_I(inode)->vol;
> +
>  	filemap_invalidate_lock(inode->i_mapping);
> +	/*
> +	 * A copy that stopped inside a cluster which was a hole leaves the
> +	 * rest of that cluster neither written nor zeroed, but writeback
> +	 * allocates the whole cluster and writes only the dirty blocks, so
> +	 * the old contents of the cluster would show through.
> +	 */
> +	if (written && iomap->flags & NTFS_IOMAP_F_WAS_HOLE) {
> +		loff_t start =3D pos + written;
> +		loff_t end =3D min_t(loff_t, round_up(start, vol->cluster_size),
> +				   i_size_read(inode));
> +		int err =3D 0;
> +
> +		if (end > start)
> +			err =3D ntfs_dirty_cluster_tail(inode, start, end);

[Severity: High]
Can this guard skip ntfs_dirty_cluster_tail() and expose stale on-disk data
below initialized_size when written =3D=3D 0 or NTFS_IOMAP_F_WAS_HOLE is un=
set?

When copy_folio_from_iter_atomic() copies 0 bytes into an already-uptodate
folio (e.g. racing with munmap()), __iomap_write_end() still marks the folio
dirty via filemap_dirty_folio() without advancing written.

If folio->private is NULL, __ntfs_write_delalloc_release() cannot punch the
LCN_DELALLOC cluster, while written =3D=3D 0 skips ntfs_dirty_cluster_tail(=
).
When vol->cluster_size > PAGE_SIZE (e.g. 64 KiB clusters), writeback then
allocates the full cluster without zeroing the remaining folios.

Separately, if a cluster is already LCN_DELALLOC with only leading folios
dirty (from the 0-copy path above, or after -EINTR stops ntfs_zero_range()
partway through), a later short write maps it without NTFS_IOMAP_F_WAS_HOLE
and skips tail zeroing after a partial-folio fault.

Commit "ntfs: allocate delalloc clusters at writeback only for dirty folios"
closes the missing-dirty-folio case, but this second path still exposes
stale disk data on 512 B sector / 64 KiB cluster volumes because
ntfs_writeback_cluster_end() checks only folio-level PAGECACHE_TAG_DIRTY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D10
