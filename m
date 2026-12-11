Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975674;
	b=TmoyE7YacTi0Wh01Wt48mZ6m5pfo+vBKvWPCTrd7aTFujxIMJ12SPK6jXix0wi3OxHHZ
	 QNpW2P+56XvFac69n1Wc2cquRmZkmNVHEoqavM8TiC/1Db5YPnw6YC1TSUebo3xxgP5Ev
	 D4bwedLgRRlnTMwzF/oAWt475Sj6E2tCluGPaw+QiEiUsy+D13M1yVsXfVcEx6KBg9Ow8
	 jVt7QuvxxtxyGGmfyEWhHaBhVoRLzhykf0TXdQ/ygnsZZIEVVx1SBFPTx3RjyHtf8bcDG
	 r64Wv1LcSa1h7hztfIv/lSTqvnykb0Sf+GvKEOP3my3HxddOGLmtQa/iizd1Cagih6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XRWpWcueKzMrHRXoS7Tb5Lu/2R+yrpWHky/7cqXE8qs=;
	b=FxCbx25+tACcDwhpb0uJ/IfX7va5YhJS0L735pTC7ouzUHKwKVeVV1KWhL92Dulo5o3h
	 ouxvE7ZgeCJIT68IX8g9MV37EUnT0eF+Dq0Z4ZRDvdWehtlhAeExsskQwWzhCEeHPPoXX
	 IiI3t35KbWyoDxREUv7nV1V0G5uyhH7P5qt4LxV+h2SqmG6Y2F4k+9GTvigoPRad4YE5n
	 0h2ni6SyfeSmxACWJ0nUgpt+nqvMIkEpth6T1YQOA6smoXfM9OAuUEacYeHx+y+hAC54D
	 KPaZ38vhHnFhoDt+lXyfciu5z6bCeLLQYmfPGNfU8mA2CdWbnCZLEQCFYJCr48Dd87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0R0S3wv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A24D606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 07:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0R0S3wv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB061F00A04;
	Fri, 11 Dec 2026 07:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975674;
	bh=XRWpWcueKzMrHRXoS7Tb5Lu/2R+yrpWHky/7cqXE8qs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0R0S3wvVL7ZCZ1k2y9nB1wHX5RC3YM6JX6DHM4uaXkA23Gc0+0PyIR82WZYcw76R
	 Sch8FuognAosxYkEZpdrD7OBk33/nKP0eVN+SezsfTxSES4nwsMDwuyqHAG3Sp5psn
	 c7+oGsBSTzuF2gFa31yEJ+hWr/wc9veNUBE3Zi7Bbe7VD6WiEX5NpeY1Yor20apvHL
	 WDMwybzvrIXT9Y8gYd22TQPGdOhrncn8NGcue5LmELSPuNy84//LeyymmHaU88PcmV
	 00Znc1RHIdhc4TfMu90eTS97GihZJl7FFVz04pBIEpGwHwvBnk9TSEi06fHt4cmENs
	 rdefSoE6QzBww==
Message-ID: <sashiko-outbox-262820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ntfs: zero up to a page that a shared mapping makes
 writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211072853.1659836-1-zhanxusheng1024@gmail.com>
References: <20261211072853.1659836-1-zhanxusheng1024@gmail.com>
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
Date: Fri, 11 Dec 2026 07:54:33 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ntfs: asymmetric size_lock on initialized_size allows torn
  64-bit reads
- [Medium] ntfs: ntfs_file_mmap_prepare() runs sync writeback under
  mmap_write_lock
- [Medium] ntfs: errseq_check_and_advance() consumes unseen writeback
  errors
- [Medium] ntfs: synchronous disk writeback in
  __ntfs_extend_initialized_size()
- [Medium] ntfs: __ntfs_extend_initialized_size() + PAGE_SIZE evicts
  faulting page
- [Low] ntfs: signed loff_t overflow in clear_size calculation
--

commit f6bdb82bbe51d4ee2da9066206b850e8416c6b44
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: zero up to a page that a shared mapping makes writable

This commit zeroes and writes back the uninitialized range before a shared
mapping page fault or mmap() advances initialized_size, and checks i_size
under the invalidate lock in ntfs_extend_initialized_size() against
concurrent truncates.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index a026459281bc6..b35549e7603dd 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1197,6 +1199,24 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct=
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
Can taking size_lock here prevent torn 64-bit reads of initialized_size when
writers do not hold it?

ntfs_attr_set_initialized_size() writes ni->initialized_size without
size_lock, and ntfs_write_da_iomap_begin_non_resident() can call it
concurrently from another page_mkwrite fault.  ntfs_file_mmap_prepare() also
reads initialized_size without size_lock.

On 32-bit SMP kernels, a torn load across a 4 GiB boundary can observe
pos <=3D init_size and skip gap zeroing, letting iomap_page_mkwrite() advan=
ce
initialized_size over unzeroed clusters and expose stale disk data.  Because
this patch carries Cc: stable@vger.kernel.org, it cannot rely on a separate
unmerged series to add writer-side size_lock.

[ ... ]

> @@ -1239,7 +1259,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *des=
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
Should ntfs_file_mmap_prepare() run synchronous disk writeback while holding
mmap_write_lock?

vm_mmap_pgoff() -> do_mmap() -> mmap_region() holds current->mm->mmap_lock
in write mode across ntfs_file_mmap_prepare(), and
ntfs_extend_initialized_size() also takes exclusive mapping->invalidate_loc=
k.

On a file preallocated with fallocate() (which allocates clusters past
initialized_size), a MAP_SHARED mmap() -- even PROT_READ on an O_RDWR
descriptor, which keeps VMA_MAYWRITE_BIT -- zeroes [old_init_size, to) and
sleeps waiting on WB_SYNC_ALL writeback, stalling all other threads in the
process and all concurrent faults or reads on the inode.  Since
ntfs_filemap_page_mkwrite() now handles gap zeroing on actual write faults,
deferring this work to page_mkwrite avoids blocking mmap().

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 3aac1d7d310f8..077f82f946841 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2620,20 +2621,52 @@ static int __ntfs_extend_initialized_size(struct =
inode *vi,
>  		goto out;
> =20
>  	if (!NInoCompressed(ni)) {
> +		errseq_t since =3D 0;
> +		bool did_zero =3D false;
> +
> +		/*
> +		 * Another flush of the range, such as a direct read, can
> +		 * clear AS_EIO before this one checks it, so check against
> +		 * the error sequence.  Mark an earlier error seen first, or a
> +		 * failure below with the same errno would not change it.
> +		 */
> +		if (flush)
> +			errseq_check_and_advance(&vi->i_mapping->wb_err, &since);

[Severity: Medium]
Does errseq_check_and_advance() here silently drop unreported writeback
errors?

Setting ERRSEQ_SEEN on vi->i_mapping->wb_err and discarding the returned
errno violates the errseq_t contract that a seen error must be reported to
userspace, and it happens even when old_init_size >=3D offset or did_zero is
false so no writeback occurs.

If background writeback fails after a writer closes its file descriptor and
a later mmap() or page_mkwrite() enters __ntfs_extend_initialized_size(), a
subsequent open() samples the already-seen wb_err via filemap_sample_wb_err=
()
and fsync() returns 0 instead of the I/O error.

>  		/*
>  		 * Zeroing skips holes, so discard cached uninitialized bytes
>  		 * before making them visible to writes or shared mappings.
> +		 * Past @new_size, a fault makes only its own page visible and
> +		 * mmap() nothing.
>  		 */
> -		clear_size =3D max_t(loff_t, i_size_read(vi), new_size);
> +		clear_size =3D flush ? new_size + PAGE_SIZE :
> +			     max_t(loff_t, i_size_read(vi), new_size);
>  		truncate_pagecache_range(vi, old_init_size, clear_size - 1);

[Severity: Low]
Can new_size + PAGE_SIZE overflow signed loff_t?

With sb->s_maxbytes =3D MAX_LFS_FILESIZE and cluster_size <=3D PAGE_SIZE,
ntfs_non_resident_attr_expand() permits sparse files up to
LLONG_MAX - PAGE_SIZE + 1, which ntfs_file_mmap_prepare() can pass as
new_size with flush =3D true.  Adding PAGE_SIZE wraps clear_size to LLONG_M=
IN
and clear_size - 1 underflows, triggering a signed-overflow warning under
CONFIG_UBSAN_SIGNED_WRAP.  Clamping clear_size to i_size_read(vi) avoids the
overflow.

[Severity: Medium]
Won't adding PAGE_SIZE to clear_size evict the faulting page and force a
double page fault?

When ntfs_filemap_page_mkwrite() calls ntfs_extend_initialized_size(inode,
pos, pos, true), truncate_pagecache_range(vi, old_init_size, pos + PAGE_SIZE
- 1) removes vmf->page from mapping->i_pages.  Right after,
iomap_page_mkwrite() -> folio_mkwrite_check_truncate() sees !folio->mapping
and returns -EFAULT (VM_FAULT_NOPAGE), forcing a second full page fault on
every forward gap-advancing store.

It also unmaps and evicts [to, to + PAGE_SIZE) beyond the mapped region when
called from ntfs_file_mmap_prepare(), contradicting the comment above.  Sin=
ce
pages at or past initialized_size are already zero-filled on read,
truncating [old_init_size, new_size - 1] is enough and keeps vmf->page
intact.

>  		if (old_init_size < offset) {
>  			err =3D iomap_zero_range(vi, old_init_size,
>  					       offset - old_init_size,
> -					       NULL, ntfs_seek_iomap_next,
> +					       &did_zero, ntfs_seek_iomap_next,
>  					       &ntfs_iomap_folio_ops, NULL);
>  			if (err)
>  				goto out;
> +			/*
> +			 * A direct read that is not excluded by i_rwsem and has
> +			 * already flushed the page cache would read the gap from
> +			 * disk once the initialized size covers it.
> +			 */
> +			if (flush && did_zero) {
> +				err =3D filemap_fdatawrite_range(vi->i_mapping,
> +							       old_init_size,
> +							       offset - 1);
> +				filemap_fdatawait_range_keep_errors(vi->i_mapping,
> +						old_init_size, offset - 1);
> +				if (!err)
> +					err =3D filemap_check_wb_err(vi->i_mapping,
> +								   since);
> +				if (err)
> +					goto out;
> +			}
>  		}

[Severity: Medium]
Is synchronous disk writeback necessary here when no O_DIRECT I/O is active?

On a sparse file with clusters larger than a page (e.g. 64K), each writable
fault allocates a full cluster while advancing initialized_size by only one
page, leaving the allocated tail uninitialized.  Every later non-contiguous
forward fault then zeroes that tail (did_zero =3D=3D true) and sleeps on
WB_SYNC_ALL writeback under exclusive filemap_invalidate_lock, and the same
happens on fallocate()-preallocated files at any cluster size.

Because this flush only guards against an O_DIRECT read seeing a newer
initialized_size after kiocb_write_and_wait(), snapshotting
ni->initialized_size in ntfs_file_read_iter() before iomap_dio_rw() and
capping initialized_size at that snapshot in the DIO read iomap callback
would close the race without stalling normal page faults.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072853.1659=
836-1-zhanxusheng1024@gmail.com?part=3D1
