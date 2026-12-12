Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067358;
	b=RxyjH8xfxoVCB1c81A6sR5iygYYOsnEFoCZmpyx70M4lyTVQLHC6m02UgLwPhm63IZot
	 zEB+e4T+Cal8Ni3HqsN0D/10nCHexdrsgY/l447sNJOsmq5Kgmz8GkEsONczSYg86KELV
	 0j9RoatWRGgMKmw7u+8DB3Ejj+LG5BPXZNIGV1AhBLonREi1oSgkYrZ6ENo+sWX1mvOtE
	 LO5DZAviGSiiF3jY0oXogYYQ5dFtDK7yw1R0ZTrP+lMBBAB7WG5oeZ71cV/kc7RT02Wtj
	 NgAC2rrXkGp27oR2rTwozU1pVsiA1wz3ljlr3ADt+SCR7qGMhYt2V6jM7DkGjSf3j1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=or8WjIh/54VqoiCot69TyNJhIUqboSEzrqMyVrmIE6w=;
	b=TUL6AEIraPgmtw7jEEuw6l9om0YdXTjeOjrCn25JmnJtrGNuLJW8UqFCjAu2J3fy+SMJ
	 /sHKf4recyyoHqGYLbnp0SzWxToYjgqLPLRtvD5vOzhZjdqCstpmHD9n9FPDvStK2oT3a
	 bBhVw7ijbfK4/G1pfQysxin1Ee4RfZkg0cwYORI8DdMuPa2sDoQr3P+Y76FmpP8TZR+xN
	 tFZQQ3YZshPqOKwlHdYSTsMdn2sL2tIajiT0Q+Di0GWEQKmpSjCU7l8IXfflGYgIEMegF
	 xrJpw9uAPkxDw8yaxj7dVepd1bRXrSixtT1XxVPPdm9BDTLVkdHVtE+nVdZf/9VYWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch2yF9cr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9CA606A31D
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 09:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch2yF9cr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E081F00936;
	Sat, 12 Dec 2026 09:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067358;
	bh=or8WjIh/54VqoiCot69TyNJhIUqboSEzrqMyVrmIE6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ch2yF9crxWi8xyLc5PZN5pdOLPnhqj7rLr2vj4Es4rZZSvGdiMCQptds/pEpCefg/
	 JB7cIO5u0N7myuVSBSSamr1vxFYHq5LfsNxw9vikDwAKh9vIgTodOHML6yDxhutMNS
	 E/EvJ+KSfaAmrrkLmE3rK36FHD3Nq4Ch8MKgH8NDWkq3veTnmVJg63mLOAydIEewWi
	 ssne97Lm4WI4QIyTCGZKUvk4p1weEB9KlHnmU0sm1QBbREmIdBMrmEHoZb8zJH75C1
	 /40PAplpScWWOCdOk8DmHu79+NT8KNapT9wnmhpRBmpxu56TFvyruwKoX8gFXEas8z
	 TNPm0Yybzi1Ng==
Message-ID: <sashiko-outbox-265271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] ntfs: zero up to a page that a shared mapping makes
 writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261212090157.2034968-1-zhanxusheng1024@gmail.com>
References: <20261212090157.2034968-1-zhanxusheng1024@gmail.com>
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
Date: Sat, 12 Dec 2026 09:22:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: asymmetric size_lock on initialized_size allows 32-bit
  torn reads
- [Medium] ntfs: skipped errseq_check_and_advance() on writeback
  submission error
- [Medium] ntfs: sync writeback under mmap_write_lock in
  ntfs_file_mmap_prepare()
- [Medium] ntfs: TOCTOU race on initialized_size in
  ntfs_filemap_page_mkwrite()
--

commit f3ca8d52e8fb890f789b3e023da3cc1420755a97
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: zero up to a page that a shared mapping makes writable

This commit zeroes the uninitialized gap before advancing initialized_size
during a shared-mapping write fault and flushes the zeroes before updating
initialized_size in both page_mkwrite() and mmap_prepare().

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a041108cecf8..af8acebff8b41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1229,6 +1231,24 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct=
 vm_fault *vmf)
>  		file_update_time(vmf->vma->vm_file);
>  	}
> =20
> +	/*
> +	 * Making the page writable moves the initialized size up to its end.
> +	 * If the page starts past the initialized size, zero what lies between
> +	 * first, as a write there would, or the tail of the last initialized
> +	 * cluster becomes readable with whatever the disk held.
> +	 */
> +	pos =3D (loff_t)vmf->pgoff << PAGE_SHIFT;
> +	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
> +	init_size =3D NTFS_I(inode)->initialized_size;
> +	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
> +	if (NInoNonResident(NTFS_I(inode)) && pos > init_size) {

[Severity: Medium]
Does taking size_lock only on this read prevent a torn 64-bit load of
ni->initialized_size?

ntfs_attr_set_initialized_size() stores ni->initialized_size without
holding write_lock_irqsave(&ni->size_lock, flags), and can run concurrently
from another page_mkwrite() fault via
ntfs_write_da_iomap_begin_non_resident().  On 32-bit SMP kernels, a torn
read across a 4 GiB boundary can observe pos <=3D init_size and skip gap
zeroing, exposing stale on-disk blocks.

Since this commit carries Cc: stable@vger.kernel.org, relying on a separate
unmerged size_lock series leaves the race open when applied standalone or
backported.  ntfs_file_mmap_prepare() also reads ni->initialized_size
without size_lock or READ_ONCE().

> +		err =3D -EIO;
> +		if (!NVolShutdown(NTFS_I(inode)->vol))
> +			err =3D ntfs_extend_initialized_size(inode, pos, pos, true);
> +		if (err)
> +			goto out_error;
> +	}
> +
>  	/*
>  	 * Serialize against truncate/fallocate which hold the lock
>  	 * exclusively while invalidating pagecache and changing extents.

[Severity: Medium]
Can ni->initialized_size shrink between this unlocked check and acquiring
filemap_invalidate_lock_shared(mapping)?

Consider a non-page-aligned file (i_size =3D 2M + 100) with preallocated
unzeroed clusters where a pwrite() over [1M, 2M) has extended
initialized_size to 2M and then fails, with rollback zeroing/flush also
failing (for example -ENOMEM or a transient -EIO):

CPU0 (page fault at 2M)             CPU1 (failing pwrite 1M..2M)
ntfs_filemap_page_mkwrite()
  init_size =3D ni->initialized_size
  /* >=3D 2M, skips zeroing */
                                    ntfs_write_rollback()
                                      filemap_invalidate_lock()
                                      /* zeroing/flush fails */
                                      truncate_pagecache_range(1M, 2M+99)
                                      /* evicts [1M, 2M), keeps EOF folio */
                                      ntfs_attr_set_initialized_size(1M)
                                      filemap_invalidate_unlock()
  filemap_invalidate_lock_shared()
  iomap_page_mkwrite()
    ...
    ntfs_attr_set_initialized_size(2M+100)  <-- exposes unzeroed [1M, 2M)

Because lend =3D 2M + 99 is not page-aligned, truncate_inode_partial_folio()
only zeroes the EOF folio and leaves it attached to mapping, and
truncate_setsize() is skipped because data_size did not change.
iomap_page_mkwrite() then succeeds and advances initialized_size over the
evicted, unzeroed [1M, 2M) gap, exposing stale disk contents.

Re-checking ni->initialized_size under filemap_invalidate_lock_shared()
(and dropping the shared lock to extend if pos > init_size) would close
this window.

[ ... ]

> @@ -1271,7 +1291,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *des=
c)
>  			   from + desc->end - desc->start);
> =20
>  		if (NTFS_I(inode)->initialized_size < to) {
> -			err =3D ntfs_extend_initialized_size(inode, to, to);
> +			err =3D ntfs_extend_initialized_size(inode, to, to, true);
>  			if (err)
>  				return err;
>  		}

[Severity: Medium]
Is it desirable to run synchronous WB_SYNC_ALL writeback here while holding
mmap_lock for write?

vm_mmap_pgoff() holds current->mm->mmap_lock exclusively across
ntfs_file_mmap_prepare(), and ntfs_extend_initialized_size() also takes
vi->i_mapping->invalidate_lock exclusively while submitting and waiting
for disk I/O across [old_init_size, to - 1].  This stalls all other threads
in the process needing mmap_lock and all concurrent faults or truncates on
the inode.

Because do_mmap() keeps VMA_MAYWRITE_BIT set for PROT_READ MAP_SHARED
mappings on O_RDWR descriptors, even read-only mappings trigger this
writeback.  For fallocate()-preallocated files written sequentially from
offset 0, deferring extension to page_mkwrite() would advance
initialized_size page-by-page in ntfs_write_da_iomap_begin_non_resident()
without gap zeroing or 2x write amplification.  On volumes with
cluster_size > PAGE_SIZE or preallocated files, passing flush=3Dtrue from
ntfs_filemap_page_mkwrite() also turns non-contiguous forward write faults
into synchronous disk writeback under exclusive invalidate_lock.

[ ... ]

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..250a61c095f1c 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2633,20 +2633,53 @@ int __ntfs_extend_initialized_size(struct inode *=
vi, const loff_t offset,
>  		goto out;
> =20
>  	if (!NInoCompressed(ni)) {
> +		/*
> +		 * Another flush of the range, such as a direct read, can
> +		 * clear AS_EIO before this one checks it, so check against
> +		 * the error sequence.
> +		 */
> +		errseq_t since =3D filemap_sample_wb_err(vi->i_mapping);

[ ... ]

> +			if (flush && did_zero) {
> +				err =3D filemap_fdatawrite_range(vi->i_mapping,
> +							       old_init_size,
> +							       offset - 1);
> +				filemap_fdatawait_range_keep_errors(vi->i_mapping,
> +						old_init_size, offset - 1);
> +				/*
> +				 * This reports an earlier error nobody has seen
> +				 * yet as well, and marks it seen, so that the
> +				 * next fault does not fail on it again.
> +				 */
> +				if (!err)
> +					err =3D errseq_check_and_advance(
> +						&vi->i_mapping->wb_err, &since);
> +				if (err)
> +					goto out;
> +			}

[Severity: Medium]
Does guarding errseq_check_and_advance() with if (!err) leave writeback
submission errors marked unseen in mapping->wb_err?

When writeback submission fails in iomap_writeback_folio() (for example
-ENOSPC or -EIO), it calls mapping_set_error() and returns the negative
error through filemap_fdatawrite_range().  Because err is non-zero,
errseq_check_and_advance() is skipped and ERRSEQ_SEEN stays clear even
though this fault or mmap() already reports the error.

On the next retry after the transient error clears, filemap_sample_wb_err()
returns 0 and errseq_check_and_advance() spuriously reports the stale error
again.  Calling errseq_check_and_advance() unconditionally while preserving
a non-zero submission error avoids failing the retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212090157.2034=
968-1-zhanxusheng1024@gmail.com?part=3D1
