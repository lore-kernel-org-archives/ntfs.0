Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554852;
	b=mErmvbw9hjEwBeh5skQ7ROr1d25Ex1TpdB9KAWrfGZlhVYNJAO65q4vhFphd6XLmJHzd
	 sZPFEN3Vp09Sy0N+LdVu7fPIRxMm4IZ3LM0B9Zwv80gG/x0HfcEyJqCkFg3QH6kHbnhuC
	 MfqiQektkhAkWUyi4w3UtsmHOVD9nRvyXYvHM92j67JGfQsyoOnwjUlNMcnJBoPp8ITMm
	 U4KX8x59sXNbd+0oPxEhMAedxmwA65aowiFEX0Yfa4oiA9AlEcQ1tqo3f5yy4qLfxn4jL
	 lD0N8WdGpia7ixsxPDNebdWPEOPyWFfIblwUAhAwM9TTwPza+ZH5eDIcCPVnblbIFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IkrO7kLPtjih22kseKIfsFWLseO8n0U6Ici5ssxCveA=;
	b=lf7Av1AF3TjEq7IRnAJP0m67DBEdKjG1AJrFOuffgXghPhz900Rk3ohhK8SvhYv8fYBM
	 ef3TAVVQUgb3kIcPm9XH7YVmqNs4K3fY3Aup7OpdeQuBAAXlhPFDvokctppwxfHO8s3bL
	 /98FYi/Kyeq3mD9hbTLZA2WkKvoYRPRhY5N91oD5JlYncW5RzvIcyg17limnUAK+tSpfY
	 qecFKWNCuXpM2739K6dRBEa4EARiT1E/YBcqB2CwfUo7Z3JOC9Xm6CrOaU01j68a55ZzL
	 5qg36AnelJGWQY1TO2x+QRBKqT5quq8IVty09aikh+VfpMzQ0GyyZzMAwW1wTwbVitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA3RSZCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B204606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 14:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZA3RSZCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E76271F000D9;
	Tue, 29 Dec 2026 14:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554852;
	bh=IkrO7kLPtjih22kseKIfsFWLseO8n0U6Ici5ssxCveA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZA3RSZCE0yZyPmsUsATtPgJcXLqXOW3I924Al4Bc9JrTp0E+fg/LAYWfRpm77drVU
	 IcX/bZhrlMEvWwVV14FKpQfuJkXzk3bsK56QUgb0X7RZeZNyE/Z0cE4N97aU8fYtZI
	 fWgP8epvUss6fOTkADTizHsx4FTDPWUn1ru/bAjP9ZVSHrcg71ayv8FUoDwa3Kybkf
	 CdkbmOZAg2YHtlP/yftc45VXQrtdLLEbSvX6rKSILrF7y7cFIObZreHxymLg+yiv0l
	 erFsRQ0Or6CEbSkHFpvCzDKid5cdPuxXVb3jXrQ98LGlHvGd9POaDasMsuVnw5ioRH
	 XEHLH36k8XYPg==
Message-ID: <sashiko-outbox-291650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] ntfs: write back the zeroes before a fault
 initializes them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229141230.1692015-3-zhanxusheng1024@gmail.com>
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
 <20261229141230.1692015-3-zhanxusheng1024@gmail.com>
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
Date: Tue, 29 Dec 2026 14:34:11 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ntfs: ntfs_file_mmap_prepare() freezes and writes disk on
  PROT_READ mmap()
- [High] ntfs: sync writeback under mmap_write_lock in
  ntfs_file_mmap_prepare()
- [Medium] ntfs: TOCTOU on sb_rdonly() and emergency state in
  ntfs_file_mmap_prepare()
- [Medium] ntfs: sync WB_SYNC_ALL writeback in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: ntfs_file_mmap_prepare() defeats initialized_size
  fast-path
- [Medium] ntfs: errseq_check_and_advance() steals or drops wb_err
  outside fsync()
- [Medium] ntfs: filemap_fdatawait_range() clears AS_EIO/AS_ENOSPC
  concurrently with DIO
--

commit 3e33f3368a913789ca948a8c098f5eb186fdffc3
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: write back the zeroes before a fault initializes them

This commit flushes zeroed ranges to disk before raising initialized_size
during page faults and shared mmap() setup, and adds freeze protection
around the extension in ntfs_file_mmap_prepare().

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 0e68214b8af42..e639187276cbb 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1367,8 +1367,16 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *de=
sc)
>  		to =3D min_t(loff_t, i_size_read(inode),
>  			   from + desc->end - desc->start);
> =20
> -		if (NTFS_I(inode)->initialized_size < to) {
> -			err =3D ntfs_extend_initialized_size(inode, to, to, false);
> +		/*
> +		 * This writes to the disk like a write fault does, so take the
> +		 * same freeze protection, which nests inside mmap_lock.  On a
> +		 * read-only volume leave the range to the write faults.
> +		 */
> +		if (NTFS_I(inode)->initialized_size < to &&
> +		    !sb_rdonly(inode->i_sb) && !ntfs_emergency_state(vol)) {
> +			sb_start_pagefault(inode->i_sb);
> +			err =3D ntfs_extend_initialized_size(inode, to, to, true);
> +			sb_end_pagefault(inode->i_sb);
>  			if (err)
>  				return err;
>  		}

[Severity: High]
Can ntfs_file_mmap_prepare() freeze and write to disk on a read-only
PROT_READ mapping?

The enclosing check tests VMA_SHARED_BIT and VMA_MAYWRITE_BIT, which
do_mmap() sets for any MAP_SHARED mapping on an O_RDWR file descriptor
even when prot is PROT_READ.  Calling sb_start_pagefault() and
ntfs_extend_initialized_size() here then hangs a PROT_READ mmap() on a
frozen filesystem while holding exclusive mmap_write_lock, stalling all
sibling threads in the process.  On an unfrozen volume, it writes zeroes
to disk, updates on-disk initialized_size, and can fail if an unrelated
earlier writeback error is pending in mapping->wb_err, even though
ntfs_filemap_page_mkwrite() already extends initialized_size on demand.

[Severity: High]
Does passing fault=3Dtrue here perform unbounded synchronous disk writeback
under exclusive mmap_write_lock?

When a file is preallocated with fallocate() and then mapped MAP_SHARED,
ntfs_seek_iomap_begin() reports the preallocated clusters as IOMAP_MAPPED,
so iomap_zero_range() zeroes [old_init_size, to) and sets did_zero.
__ntfs_extend_initialized_size() then runs filemap_fdatawrite_range()
(WB_SYNC_ALL) and uninterruptible filemap_fdatawait_range() over the whole
range while holding current->mm->mmap_lock in write mode,
sb_start_pagefault(), and exclusive mapping->invalidate_lock.  On a large
preallocated file this stalls sibling threads needing mmap_lock, blocks
concurrent faults and FIFREEZE, cannot be interrupted by SIGKILL, and
doubles write traffic if the caller writes to the mapping.

[Severity: Medium]
Can ntfs_file_mmap_prepare() race with shutdown or emergency read-only
remount between the guard check and sb_start_pagefault()?

sb_rdonly() and ntfs_emergency_state() are checked before taking freeze
protection and are not rechecked afterward:

CPU0                              CPU1
ntfs_file_mmap_prepare()
  !sb_rdonly() && !emergency
                                  ntfs_force_shutdown()
                                    bdev_freeze()
  sb_start_pagefault()  (blocks)
                                    bdev_thaw()
                                    NVolSetShutdown(vol)
  (wakes up)
  ntfs_extend_initialized_size()  <-- writes on shut-down volume

The same window exists when ntfs_handle_error() sets SB_STATE_EMERGENCY_RO
while frozen, or on a forced read-only remount.  Over sparse holes where
did_zero is false, ntfs_attr_set_initialized_size() updates on-disk
initialized_size and dirties the MFT record; over allocated clusters,
folios are dirtied or written out on a forced read-only volume.
Rechecking both conditions after sb_start_pagefault(), as
ntfs_filemap_page_mkwrite() does for ntfs_emergency_state(), avoids this.

[Severity: Medium]
Does passing fault=3Dtrue defeat the initialized_size < to fast-path for
files with an unallocated tail cluster?

With fault=3Dtrue, ntfs_extend_initialized_size() calls
ntfs_init_size_limit(), which rounds size down to cluster_size whenever
to is not cluster-aligned and lies in an unallocated tail cluster.
Because ni->initialized_size then stays strictly below to, every repeated
MAP_SHARED mmap() still enters this branch and acquires
sb_start_pagefault(), exclusive mapping->invalidate_lock, and exclusive
ni->runlist.lock under mmap_write_lock only to return as a no-op.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index a6357f675a6d2..8a10cb7d3152b 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -2712,11 +2712,19 @@ int __ntfs_extend_initialized_size(struct inode *=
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
> +		bool did_zero =3D false;

[ ... ]

> +			if (fault && did_zero) {
> +				int err2;
> +
> +				err =3D filemap_fdatawrite_range(vi->i_mapping,
> +							       old_init_size,
> +							       offset - 1);

[Severity: Medium]
Does running WB_SYNC_ALL writeback here regress non-contiguous write
faults into synchronous storage round-trips under exclusive locks?

On volumes with cluster_size larger than PAGE_SIZE (such as 64 KiB
clusters), a write fault on page 0 allocates the full cluster while
ntfs_write_da_iomap_begin_non_resident() advances ni->initialized_size
only to the end of that page.  Subsequent strided write faults within the
same cluster, or forward-jumping faults after fallocate(), hit did_zero
and block in filemap_fdatawrite_range() and filemap_fdatawait_range()
while holding mmap_lock or the VMA lock, sb_start_pagefault(), and
exclusive mapping->invalidate_lock, stalling concurrent faults, truncates,
and fallocates on the inode.

> +				/*
> +				 * Report the error through the error sequence,
> +				 * which also catches an earlier one that nobody
> +				 * has seen yet, and mark it seen.  Clear AS_EIO
> +				 * and AS_ENOSPC as well, as fsync() does, or the
> +				 * next flush of the file fails on them again.
> +				 */
> +				filemap_fdatawait_range(vi->i_mapping,
> +							old_init_size, offset - 1);

[Severity: Medium]
Can filemap_fdatawait_range() clear AS_EIO and AS_ENOSPC out from under a
concurrent O_DIRECT flush?

__ntfs_extend_initialized_size() holds mapping->invalidate_lock without
i_rwsem, while O_DIRECT reads and writes hold i_rwsem without
invalidate_lock and rely on filemap_check_errors() inside
filemap_write_and_wait_range() to detect async writeback errors:

CPU0                              CPU1
ntfs_filemap_page_mkwrite()       ntfs_file_read_iter() (O_DIRECT)
  __ntfs_extend_initialized_size()  iomap_dio_rw()
    filemap_fdatawrite_range()        kiocb_write_and_wait()
                                        filemap_write_and_wait_range()
                                          (async bio fails -> sets AS_EIO)
    filemap_fdatawait_range()
      filemap_check_errors()  <-- clears AS_EIO; return value ignored
                                          filemap_check_errors() -> 0

The O_DIRECT read then proceeds and returns stale on-disk data without
error, and an O_DIRECT write buffered fallback in ntfs_dio_write_iter()
can similarly ignore a flush failure and return success.  Using
filemap_fdatawait_range_keep_errors() avoids clearing those flags
concurrently.

> +				err2 =3D errseq_check_and_advance(&vi->i_mapping->wb_err,
> +								&since);
> +				if (!err)
> +					err =3D err2;

[Severity: Medium]
Can errseq_check_and_advance() on a local cursor steal or silently drop
unseen writeback errors outside fsync()?

When filemap_fdatawrite_range() returns a direct error without updating
mapping->wb_err (such as -EROFS or -EIO from ntfs_emergency_state() in
ntfs_writepages()), errseq_check_and_advance() still sets ERRSEQ_SEEN on
mapping->wb_err and then err2 is discarded because err is already
non-zero, dropping any pending unseen writeback error.  Conversely, when
zeroing writeback succeeds, an unrelated prior unseen writeback error
causes mmap() to fail or page_mkwrite() to deliver SIGBUS while marking
the error seen so a subsequent open() and fsync() return 0.  Using
filemap_check_wb_err() instead checks for errors without advancing
ERRSEQ_SEEN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229141230.1692=
015-1-zhanxusheng1024@gmail.com?part=3D2
