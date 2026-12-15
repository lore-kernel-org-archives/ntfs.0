Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320575;
	b=MZwhWntML1In38zin4z0c0q2vYSjtv6Lu1/6ISf3/taAjURgkXaM06yF4rwd1qPFzY1D
	 ioX5O87QmeTowTwbJ+FLRagFju+zsjvtvIHPn7Jv8js/1v37A3QejJTRC07m/SKBFBT4n
	 zWaRib49prz6fsKlTe+9CjZktVhEUizdwKPfK/uLSmfEdiJQggfaWZ9bh9LAouVVF4grN
	 kZkjUjMDj9BznmpR7VmFESnDDT/pReu4noQYjWn66PX1DZrnHbgrtDoZUBGcJKNLVjO/v
	 2lHrS0BnO+szd3KfsvWRGSvBHbrj1EXaT8onLcejNIQSD3FluoSXAdjvGQHzKDQykow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+1SrVeNBkXhrm8nZrs3ibp1RnUiQK5jRb+TX9mudztg=;
	b=KKrbI9zvsES4ZfbHb+EZj355V8e6bb+Q863Jx8sSxjn2AKrkVuG9I0sm7vL9EkMBa/bE
	 TkGuojWYNcESqLXi2YXWqgn7+OuaTy7BdOL/cRDqokp86aaLvRizAIaX5iwg1pOmETQfL
	 5+qCYV7GG9bbOIidIJKOC9Pykr6+JShmCz+qNMKDUWCo9U4zuCOmrFXkuPo1LixCx4MBG
	 9sTegP5srlscYFc9egXKkxa7lYyy5F7jbC/7Bya3k9+qF0u8pmi1E+ZJv7AHhclOcMb1W
	 m5vBEyVncM2EDeKKqy+Hk4YRdrfC93VeooCi4IceFsuUP9MHMllqmvidGqqmSfLr2Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gx/kg8Fm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAA8606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 07:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gx/kg8Fm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7751F01568;
	Tue, 15 Dec 2026 07:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320574;
	bh=+1SrVeNBkXhrm8nZrs3ibp1RnUiQK5jRb+TX9mudztg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gx/kg8FmFWkAEsuH2kGnk0pu6RGEOdBc4uSPvKs5faNqlgQWnW/8u1upVFlzf68F2
	 VZOGhzN4DR073vNkmMv2ks0p/uRc/QMHKwQT5yXBbvtKWTJLTmYXnBhTSpA8WHgGDN
	 4wHJ4y7EiO3BtRLrDklk4sQnQ+rxOm0hEQdGowCJhOze0ND1cGtqqkDAXsx1rYlmJv
	 5RVzJHnNhB2iuMZHuzIcMAl/sQbOgU3qzFtv3dF1lrpbpqW3Y7YymaOJjmPRiffBcR
	 OVFPvzgpNpvt0DBOPRw2bPM4VJAIuxtuKhb0BvIfdMxCzVZT/Gz1DZ4ZQGVG28NpFL
	 B8uSAjEZMBFjA==
Message-ID: <sashiko-outbox-270144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/2] ntfs: write back the zeroes before a fault
 initializes them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215072605.3052861-3-zhanxusheng1024@gmail.com>
References: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
 <20261215072605.3052861-3-zhanxusheng1024@gmail.com>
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
Date: Tue, 15 Dec 2026 07:42:54 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ntfs: sb_start_pagefault() in ntfs_file_mmap_prepare() blocks
  PROT_READ mmap()
- [High] ntfs: sync writeback under mmap_write_lock in
  ntfs_file_mmap_prepare()
- [High] ntfs: incomplete sb_rdonly() check in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: TOCTOU on sb_rdonly() and NVolShutdown() in
  ntfs_file_mmap_prepare()
- [Medium] ntfs: synchronous WB_SYNC_ALL writeback in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: defeated initialized_size fast-path in
  ntfs_file_mmap_prepare()
- [Medium] ntfs: errseq_check_and_advance() steals wb_err outside
  fsync()
- [Medium] ntfs: filemap_fdatawait_range() clears AS_EIO/AS_ENOSPC
  during DIO
--

commit 23774f9345ee17a99e7945fce2e1538123d5ef8c
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: write back the zeroes before a fault initializes them

This commit flushes zeroed gap pages synchronously to disk before advancing
initialized_size during write faults and shared writable mmap(), checking
writeback errors via mapping->wb_err.  It also wraps the extension in
ntfs_file_mmap_prepare() in sb_start_pagefault() and skips or fails
initialization on read-only volumes.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index b3393147c962b..c9ce2522cfad2 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1272,7 +1272,9 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct =
vm_fault *vmf)
>  			return VM_FAULT_NOPAGE;
>  		}
>  		err =3D -EIO;
> -		if (!NVolShutdown(NTFS_I(inode)->vol))
> +		if (sb_rdonly(inode->i_sb))
> +			err =3D -EROFS;
> +		else if (!NVolShutdown(NTFS_I(inode)->vol))
>  			err =3D ntfs_extend_initialized_size(inode, pos, pos, true);
>  		if (err)
>  			goto out_error;

[Severity: High]
Does placing the sb_rdonly() check inside if (limit > init_size) let write
faults mutate a read-only volume when limit <=3D init_size?

After an errors=3Dremount-ro transition in ntfs_handle_error() while a
writable shared mapping is open, any fault within initialized_size (or on a
resident file, or on page 0 when initialized_size is 0) skips this check and
falls through to iomap_page_mkwrite() -> __ntfs_write_iomap_begin().  Neith=
er
that path nor ntfs_writepages() checks sb_rdonly(), so clusters can be
allocated and MFT records or folios dirtied on a read-only superblock,
contrary to the comment in ntfs_file_mmap_prepare().  Checking sb_rdonly()
once right after sb_start_pagefault() would cover all write faults.

> @@ -1316,8 +1318,17 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *de=
sc)
>  		to =3D min_t(loff_t, i_size_read(inode),
>  			   from + desc->end - desc->start);
> =20
> -		if (NTFS_I(inode)->initialized_size < to) {
> -			err =3D ntfs_extend_initialized_size(inode, to, to, false);
> +		/*
> +		 * This writes to the disk like a write fault does, so take the
> +		 * same freeze protection, which nests inside mmap_lock.  On a
> +		 * read-only volume leave the range to the write faults, which
> +		 * fail.
> +		 */
> +		if (NTFS_I(inode)->initialized_size < to &&
> +		    !sb_rdonly(inode->i_sb)) {
> +			sb_start_pagefault(inode->i_sb);
> +			err =3D ntfs_extend_initialized_size(inode, to, to, true);
> +			sb_end_pagefault(inode->i_sb);
>  			if (err)
>  				return err;
>  		}

[Severity: High]
Can calling sb_start_pagefault() and ntfs_extend_initialized_size() here
block a PROT_READ MAP_SHARED mmap() on a frozen filesystem and write to disk
for a read-only mapping?

do_mmap() sets both VMA_SHARED_BIT and VMA_MAYWRITE_BIT for any MAP_SHARED
mapping on an O_RDWR file descriptor, even when prot is PROT_READ.  Entering
sb_start_pagefault() in .mmap_prepare hangs indefinitely on a frozen volume
while holding exclusive mmap_write_lock(current->mm), stalling sibling
threads and /proc/<pid>/maps readers, and advances on-disk initialized_size
for a mapping that may never be written to.  Since
ntfs_filemap_page_mkwrite() now handles gap zeroing on demand, is eager
extension in ntfs_file_mmap_prepare() still needed?

[Severity: High]
Does passing fault =3D true to ntfs_extend_initialized_size() here trigger
synchronous disk writeback across the entire mapped range while holding
mmap_write_lock(current->mm)?

On a large file preallocated with fallocate(), iomap_zero_range() zeroes
[old_init_size, to) and __ntfs_extend_initialized_size() now runs
filemap_fdatawrite_range() (WB_SYNC_ALL) and uninterruptible
filemap_fdatawait_range() under mmap_write_lock, sb_start_pagefault(), and
exclusive mapping->invalidate_lock.  This stalls all sibling threads in the
process, blocks FIFREEZE, cannot be interrupted by SIGKILL, and causes 2x
write amplification when the caller immediately overwrites the mapping.

[Severity: Medium]
Is there a TOCTOU race checking NVolShutdown() and sb_rdonly() before
sb_start_pagefault() without re-checking them after?

CPU0                              CPU1
ntfs_file_mmap_prepare()
  NVolShutdown() -> false
  sb_rdonly() -> false
                                  ntfs_force_shutdown()
                                    bdev_freeze(sb->s_bdev)
  sb_start_pagefault(sb)
    (blocks on freeze)
                                    bdev_thaw(sb->s_bdev)
                                    NVolSetShutdown(vol)
  (wakes up)
  ntfs_extend_initialized_size()  <-- runs on shut-down volume

Similarly, ntfs_handle_error() under ON_ERRORS_REMOUNT_RO can set SB_RDONLY
concurrently without freeze synchronization, letting
ntfs_extend_initialized_size() dirty the MFT record or write zeroes to disk
on a read-only volume.  Re-checking both flags after sb_start_pagefault()
would close this window.

[Severity: Medium]
Does passing fault =3D true here defeat the initialized_size < to fast path=
 on
files with an unallocated tail cluster?

With fault =3D true, ntfs_extend_initialized_size() calls
ntfs_init_size_limit(), which rounds size down to the start of an
unallocated tail cluster.  On a file whose i_size is not cluster-aligned
(for example after ftruncate()), initialized_size remains strictly below to,
so every subsequent MAP_SHARED mmap() enters sb_start_pagefault() and takes
exclusive mapping->invalidate_lock and ni->runlist.lock only to return
without doing any work.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 8eecb5e007e0b..21234983c3ce7 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2662,11 +2662,19 @@ int __ntfs_extend_initialized_size(struct inode *=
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
Will running synchronous WB_SYNC_ALL writeback here regress page-fault
latency for non-contiguous writes in ntfs_filemap_page_mkwrite()?

When cluster_size > PAGE_SIZE (such as 64 KiB clusters),
ntfs_write_da_iomap_begin_non_resident() allocates the full cluster on the
first fault but advances initialized_size only to the end of that page.
Strided or reverse-order write faults within the cluster (or on a file grown
after mmap() via fallocate()) then hit fault && did_zero and block on
synchronous disk writeback while holding exclusive mapping->invalidate_lock,
stalling concurrent faults and operations on the inode.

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
Can filemap_fdatawait_range() clear AS_EIO or AS_ENOSPC out from under a
concurrent O_DIRECT read or write?

CPU0 (page fault / mmap)          CPU1 (O_DIRECT read)
__ntfs_extend_initialized_size()  ntfs_file_read_iter()
  (holds invalidate_lock)           (holds i_rwsem shared)
                                    iomap_dio_rw()
                                      kiocb_write_and_wait()
                                        filemap_write_and_wait_range()
                                          (writeback fails, sets AS_EIO)
  filemap_fdatawait_range()
    filemap_check_errors()
      (clears AS_EIO)
                                          filemap_check_errors()  <-- retur=
ns 0

Because filemap_write_and_wait_range() relies on AS_EIO/AS_ENOSPC rather
than wb_err, a concurrent O_DIRECT read can miss the flush failure and read
stale data from disk.  Calling filemap_fdatawait_range_keep_errors() would
avoid clearing those flags.

> +				err2 =3D errseq_check_and_advance(&vi->i_mapping->wb_err,
> +								&since);
> +				if (!err)
> +					err =3D err2;

[Severity: Medium]
Can calling errseq_check_and_advance() on mapping->wb_err with a local since
steal unseen writeback errors from fsync() and fail unrelated faults?

If an earlier async writeback error has not been seen yet,
filemap_sample_wb_err() returns 0; even when this fault's writeback
succeeds, errseq_check_and_advance() returns that prior error (failing
mmap() with -EIO or delivering SIGBUS on a write fault) and sets
ERRSEQ_SEEN, so a subsequent open() + fsync() returns 0.  Conversely, when
filemap_fdatawrite_range() itself returns an error, errseq_check_and_advanc=
e()
still sets ERRSEQ_SEEN while if (!err) discards err2, silently dropping the
unseen writeback error.  As Documentation/core-api/errseq.rst describes,
one-off checks that discard since should use errseq_check() instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215072605.3052=
861-1-zhanxusheng1024@gmail.com?part=3D2
