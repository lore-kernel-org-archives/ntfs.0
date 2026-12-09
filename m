Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843364;
	b=TtRXMHMBfQplolaSxy+sk6vXXM3s4hhBcV0oWIZZrb+5+JdIV7OaL4LeSvrDSn/9SROL
	 1XH4JlyX04CLdUXP7OlaaGEPLp6dniE01GW4N295boK+gx71AGYrKGIVrQ5ChCRiRv94V
	 S5w1jfyEIVXWCuVaa5U5iN9AQqu3z9ZFmcHTmoUB2ySRm0pUgEHQ3Me4qHVwjIVLd+OcM
	 WF3rqbBqEsbEDra/j/MDIkAWN81+CdpdsgcdB4sYGrpSfUzqn3S/7WZCZxViwxBYeimj1
	 Xd5Rnz9Jj/w/Ehr4LNOPf65S5tYlJ2cfDV37q9otpghO2aGMIjjWpOb09SJ0ewN+12Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=msvlyE3r/pbkxQ0Td7IWlmjsRsU2QdcYDj+48XgI3IQ=;
	b=237KR5tuuHF7kmzyxR6ZafOq+1gIASGgi1vXhByMg5+Mw3/oMsn/aXh3aeA+ulK6qMu8
	 N28rK2h4wSSPDybcfcVX5jmS5uJmWkfRIjYymUZ7+WBfww/t+QsRBEokaJvzqRrj47HUq
	 LNiPhFtmcvZPRQfnsykutewB6S73ahcdjqbaliVOipN/0BK7VGxEMRdnWylueUIdnJeSj
	 fwfhvvNakd6ALqr+nVUQh0k/XenoTInYpwGQ15093wHRsy6gZ6HxmhvQRHoDBeEeN+wyj
	 PU1D1CmJuCu47sSfvaqGog/8cn+CK6avp4OCVq/ute8SYHwFpV4d058phlBDS+3bhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU0wZ8P3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0264606A331
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 19:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU0wZ8P3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8DB1F0092B;
	Wed,  9 Dec 2026 19:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843363;
	bh=msvlyE3r/pbkxQ0Td7IWlmjsRsU2QdcYDj+48XgI3IQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZU0wZ8P3p5xIu2J2PZrQwBr8lCZ5lv3gHUNgGCQh+eyIX1wH7TlESkY61+m+H8vTc
	 aNEkAVreT0VE9zGWq+VbnkioPRGk6nZEcgldg4ZiUJNgkXFcDkC4/FAeIV5JOaSA9Y
	 A7x+cmyqPWTSuPBV61YMTpy1tcCXyu4oySSFaMtWKxX44Po/l9HDvKNNKhFEKIkV2Y
	 Acwxy50SwHhfC+B8GFScg7q1CIlI/vcD+jpDzZSDv7CPAEDCtFeL5ODVxyAJ9cLUM/
	 9DEAkqll9sLLu2K9nTlv+z47zPcP4OzBg2+tpiXQ0nEP27tYArKyY9QXuwRPG62RQQ
	 BagHdme4cBdCQ==
Message-ID: <sashiko-outbox-259428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: write-protect the end-of-file page when a write
 extends the file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209-ntfs-write-pagecache-extend-v1-1-d637b8a31106@proton.me>
References: <20261209-ntfs-write-pagecache-extend-v1-1-d637b8a31106@proton.me>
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
Date: Wed, 09 Dec 2026 19:09:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: ntfs_expand_for_write() races with page_mkwrite() and
  zeroes mmap data
- [Medium] ntfs: ntfs_expand_for_write() exposes stale post-EOF mmap
  bytes on race
- [Medium] ntfs: ntfs_pagecache_extend() in write path adds lock and TLB
  shootdown cost
- [Low] ntfs: Fixes trailer cites fbd74e665e18 instead of b041ca562526
--

commit b7a688a4e32fda7835618dc0351c1350ae9f2e0a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> ntfs: write-protect the end-of-file page when a write extends the file
>
> ntfs_expand_for_write() raises i_size through ntfs_attr_expand() before
> the write copies its data, but does not call ntfs_pagecache_extend()
> as an extending truncate and fallocate do. The page that held the old
> end of file can then keep a writable PTE, so a store through a shared
> mapping into that page past the old end of file does not go through
> ->page_mkwrite(). With 512-byte clusters the stored byte reads back
> as zero after a remount.
>
> Call ntfs_pagecache_extend() once the size is raised.
>
> Fixes: fbd74e665e18 ("ntfs: file extension before write submission")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
Should the Fixes tag point to b041ca562526 ("ntfs: update iomap and address
space operations") instead of fbd74e665e18 ("ntfs: file extension before
write submission")?

fbd74e665e18 only moved the ntfs_attr_expand() call from
__ntfs_write_iomap_begin() into ntfs_expand_for_write().  In b041ca562526,
__ntfs_write_iomap_begin() already raised i_size before iomap_write_iter()
checked old_size, so pagecache_isize_extended() was already skipped on
extending writes.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 31ff35176e05b..d52ad509e993a 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -845,6 +846,14 @@ static int ntfs_expand_for_write(struct ntfs_inode *=
ni, loff_t end)
>  	mutex_lock(&mrec_ni->mrec_lock);
>  	err =3D ntfs_attr_expand(ni, end, prealloc_size);
>  	mutex_unlock(&mrec_ni->mrec_lock);
> +	/*
> +	 * Write-protect the page that held the old end of file, so that the
> +	 * next store to it through a shared mapping goes through
> +	 * ->page_mkwrite(), as after truncate up and fallocate.
> +	 */
> +	if (!err)
> +		ntfs_pagecache_extend(VFS_I(ni), old_size,
> +				      i_size_read(VFS_I(ni)));
> =20
>  	return err;
>  }

[Severity: High]
Can this race with ntfs_filemap_page_mkwrite() and zero out a committed
shared-mapping write?

Unlike ntfs_setattr_size() and ntfs_fallocate(), ntfs_file_write_iter()
and ntfs_expand_for_write() do not hold filemap_invalidate_lock().
ntfs_filemap_page_mkwrite() only takes filemap_invalidate_lock_shared(),
not inode_lock(), so a write fault can run between i_size_write() and
ntfs_pagecache_extend():

CPU0                              CPU1
ntfs_expand_for_write()
  ntfs_attr_expand()
    i_size_write(vi, end)
                                  ntfs_filemap_page_mkwrite()
                                    filemap_invalidate_lock_shared()
                                    iomap_page_mkwrite()
                                      raises ni->initialized_size
                                      folio_mark_dirty(folio)
                                    store commits past old_size
  ntfs_pagecache_extend()
    pagecache_isize_extended()
      folio_zero_segment()  <-- zeroes CPU1's store

On sub-page cluster sizes such as 512 bytes, a concurrent shared-mapping
store into [old_size, min(pos, PAGE_SIZE)) commits on the dirty old-EOF
folio before pagecache_isize_extended() zeroes that range, silently
losing the mmap write.

Holding filemap_invalidate_lock() across ntfs_attr_expand() and
ntfs_pagecache_extend() would close this window.

[Severity: Medium]
Does unmapping the old-EOF page here without zeroing its tail expose
stale post-EOF mmap bytes in the gap [old_size, pos)?

When the cluster size is at least PAGE_SIZE (or end stays within the same
cluster as old_size), pagecache_isize_extended() returns early without
zeroing the folio tail, and ntfs_pagecache_extend() still calls
unmap_mapping_range() while filemap_invalidate_lock() is not held:

CPU0                              CPU1
ntfs_file_write_iter()
  ntfs_expand_for_write()
    i_size_write(vi, end)
    ntfs_pagecache_extend()
      unmap_mapping_range()
                                  store to shared mapping faults
                                  ntfs_filemap_page_mkwrite()
                                    raises ni->initialized_size
                                    (post-EOF tail not zeroed)
  ntfs_extend_initialized_size()
    skips folio  <-- stale tail exposed in [old_size, pos)

Unlike ntfs_setattr_size() and ntfs_fallocate(), this path does not zero
the old-EOF folio under filemap_invalidate_lock().  The unmap forces a
concurrent shared mapping into ntfs_filemap_page_mkwrite(), advancing
ni->initialized_size so stale post-EOF bytes remain visible.

Holding filemap_invalidate_lock() across the size and initialized-size
extension and zeroing the partial old-EOF folio would prevent this.

[Severity: Medium]
Will calling ntfs_pagecache_extend() on every extending write add
unnecessary i_mmap_rwsem locking and TLB shootdowns to small appends?

Whenever old_size is not page-aligned, ntfs_pagecache_extend() calls
unmap_mapping_range(), which acquires mapping->i_mmap_rwsem even on
unmapped files.  On mapped files it zaps all PTEs, including read-only
and private mappings, forcing concurrent readers to refault.

On sub-page cluster sizes, pagecache_isize_extended() already calls
folio_mkclean() with a TLB shootdown before unmap_mapping_range() walks
the VMAs and issues a second shootdown.

Using folio_mkclean() when the file is mapped would avoid the unmapped
lock, reader refaults, and duplicate shootdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ntfs-write=
-pagecache-extend-v1-1-d637b8a31106@proton.me?part=3D1
