Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236598;
	b=KAeK9DLEcliAgeot+O/dkdVgC2vkG0/F3OLI+Y8dxi0HysL7aReZAC1uA0B+LQr2W2H/
	 pA1YYZHIYsRtYbNiVylQsJquPWYRuqO2tHGlKIrB2GRruG4Jdy90RM8pP0SY89E2Q4dhX
	 s2fOw3M2geQeM4B3fXslO6Xn+9cv9+ySE9C+lBqJuaRrst+JtfcxzS8ofjiy2v5bn/mAC
	 SzS4fgt0+3pCRzEtn90togr2LmeOD6oX50vsA+lltjE19Zq2Fzl4B18lELAwcWKxmsxni
	 9AdS172heXIs5mAzvCAx0ttXK9DZvj6o+uzfx6uZiTkCi0/siG11HaPBvQzNnKXyRqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qfJbndUv+EadbSuA4tThvGj73mqodNWMnuZDtRN92WE=;
	b=bo02CG0CIixD2PRy58kOwDN22SyQynXbp07XiGLvqGigg0RHiSKA2WRIc45mwNBE+IFf
	 XZy52+nzDbtWrPLO0R4rdAevlA3xjSiNINAiKJZOBndwjGi4OEkpX116vY1P7ttkvJNMq
	 U2xVzG5/LgciJFdLgTBBEpBljcA3U09Sk8E/O14TQVSDjbsSWPvF1xadqY3LhkSrnTMt+
	 p1QPlJNYhopow4A0quvEmv8tnsNpkAkF1A24CvR4skcecRQdZywTYrAm7jRlYz2XREMSM
	 obHOzrCTJ+0VS+a6UNAs4Fgv8S4LHOANxvyuG7hevSPiYlFmjLUP+Jtr4zeR+i26eWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l98zktUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4727606A327
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 08:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l98zktUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F38A1F01567;
	Mon, 14 Dec 2026 08:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236597;
	bh=qfJbndUv+EadbSuA4tThvGj73mqodNWMnuZDtRN92WE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l98zktUlleBxE+1SvNh5rMBn4sJPuGEezWby1NqDJm+LAkurBMiZT5emAffZaigrP
	 bqwaREKiAA1Rp2qdQpHQQynEhmTmHAM//3+6UZhgYgSaVA6V9kO4pqg+FPqBoshRdY
	 Visld5qBi3p5eDc68r4nSBEqMpj0tgxOVLonfz5SHFBp21y9zDHjeKVpnGG11SAegK
	 dVQo9L4kOnpKckrDkaNiZ7/YL9W5Cn5sS6ViRxNYgrWvoANhtpQMNQ396Sb7enXSEV
	 VYLpHHpu3X5n5+L703q69vhGh1hOGLdWhaehh/GUVMkPztPGcUcx+i+kyQxHtDAM1y
	 jhUxhAh4tm1vA==
Message-ID: <sashiko-outbox-268091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] ntfs: zero up to a page that a shared mapping makes
 writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214080449.2666374-1-zhanxusheng1024@gmail.com>
References: <20261214080449.2666374-1-zhanxusheng1024@gmail.com>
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
Date: Mon, 14 Dec 2026 08:23:16 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] ntfs: sparse cluster exposed before zeroing in
  ntfs_filemap_page_mkwrite()
- [High] ntfs: unguarded sync writeback in ntfs_file_mmap_prepare()
- [Medium] ntfs: sync writeback under mmap_write_lock in
  ntfs_file_mmap_prepare()
- [Medium] ntfs: sync writeback and EOF off-by-one in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: unconditional size_lock rwlock overhead in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: asymmetric size_lock on initialized_size allows 32-bit
  torn reads
- [Low] ntfs: off-by-one EOF check in ntfs_filemap_page_mkwrite()
--

commit d94be750772126d1a518d92f4c8498fde41b455b
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: zero up to a page that a shared mapping makes writable

This patch zeroes and synchronously writes back the gap between
initialized_size and the faulting page in ntfs_filemap_page_mkwrite(),
and adds synchronous writeback to ntfs_extend_initialized_size() when
called from page faults and ntfs_file_mmap_prepare().

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a041108cecf8..599d2cd30ce13 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1229,11 +1232,43 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struc=
t vm_fault *vmf)
>  		file_update_time(vmf->vma->vm_file);
>  	}
> =20
> +	pos =3D (loff_t)vmf->pgoff << PAGE_SHIFT;
> +retry:
>  	/*
>  	 * Serialize against truncate/fallocate which hold the lock
>  	 * exclusively while invalidating pagecache and changing extents.
>  	 */
>  	filemap_invalidate_lock_shared(mapping);
> +
> +	/*
> +	 * Making the page writable moves the initialized size up to its end.
> +	 * If the page starts past the initialized size, zero what lies between
> +	 * first, as a write there would, or the tail of the last initialized
> +	 * cluster becomes readable with whatever the disk held.  Check under
> +	 * the lock: the rollback of a failed write can lower the initialized
> +	 * size.  Past the end of the file, iomap_page_mkwrite() fails the
> +	 * fault.
> +	 */
> +	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
> +	init_size =3D NTFS_I(inode)->initialized_size;
> +	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);

[Severity: Medium]
Does taking size_lock with IRQs disabled on every shared write fault add
unnecessary contention on the common pos <=3D init_size fast path?

In struct ntfs_inode, size_lock sits at offset 0 in the same cacheline as
read-mostly fields like state, flags, mft_no, and vol, so every fault
bounces that cacheline across CPUs.  The main writers such as
ntfs_attr_set_initialized_size() do not hold size_lock anyway, so this
pays IRQ-off rwlock overhead without serializing against them.

[Severity: Medium]
Can a concurrent write fault on 32-bit SMP still observe a torn 64-bit
initialized_size here?

ntfs_attr_set_initialized_size() writes ni->initialized_size without
taking size_lock, and ntfs_write_da_iomap_begin_non_resident() calls it
while holding only filemap_invalidate_lock_shared().  Two concurrent
write faults on a file larger than 4 GiB can interleave:

CPU0                              CPU1
ntfs_filemap_page_mkwrite()       ntfs_filemap_page_mkwrite()
  filemap_invalidate_lock_shared()  filemap_invalidate_lock_shared()
  ...
  ntfs_attr_set_initialized_size()
    write high word (1)
                                    read_lock_irqsave(&ni->size_lock)
                                    init_size =3D ni->initialized_size
                                      <-- reads 0x1_fffff000 (torn)
    write low word (0x00000000)

If CPU1 is faulting at 5 GiB, it sees pos <=3D init_size, skips gap
zeroing, and lets iomap_page_mkwrite() advance initialized_size over
unzeroed clusters, exposing stale disk contents.  ntfs_file_mmap_prepare()
also reads ni->initialized_size without size_lock or READ_ONCE().

> +	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
> +	    pos > init_size && pos <=3D i_size_read(inode)) {

[Severity: Low]
Should this check be pos < i_size_read(inode) rather than <=3D?

pos is the start of the faulting page, so when a concurrent truncate
shrinks i_size to a page-aligned offset equal to pos,
folio_mkwrite_check_truncate() treats the folio as wholly past EOF and
fails the fault with -EFAULT.  Because ntfs_extend_initialized_size()
also allows new_size <=3D i_size_read(vi), using <=3D unnecessarily zeroes
the gap, flushes it to disk, and advances initialized_size for an
out-of-bounds fault.

> +		filemap_invalidate_unlock_shared(mapping);
> +		/* lowered again meanwhile: let the fault be retried */
> +		if (extended) {
> +			sb_end_pagefault(inode->i_sb);
> +			return VM_FAULT_NOPAGE;
> +		}
> +		err =3D -EIO;
> +		if (!NVolShutdown(NTFS_I(inode)->vol))
> +			err =3D ntfs_extend_initialized_size(inode, pos, pos, true);
> +		if (err)
> +			goto out_error;
> +		extended =3D true;
> +		goto retry;
> +	}

[Severity: Critical]
Can advancing initialized_size across a sparse hole before
iomap_page_mkwrite() runs expose raw unzeroed disk blocks to concurrent
readers?

Consider 64K clusters with initialized_size <=3D 64K, an LCN_HOLE at
[64K, 128K), and a write fault at pos =3D 68K:

CPU0 (write fault at 68K)         CPU1 (read at 64K)
ntfs_filemap_page_mkwrite()
  ntfs_extend_initialized_size()
    evict [64K, 68K), skip hole
    initialized_size =3D 68K
  iomap_page_mkwrite()
    ntfs_attr_map_cluster()
      allocate raw cluster 1
      publish in runlist & MFT
      drop runlist.lock/mrec_lock
                                  ntfs_read_iomap_begin_non_resident()
                                    64K < initialized_size (68K)
                                    return IOMAP_MAPPED
                                    read raw disk blocks <-- stale data
    ntfs_dio_zero_range()

Because ntfs_attr_map_cluster() publishes the unzeroed cluster and drops
its locks before the sleeping ntfs_dio_zero_range() call, concurrent
readers of [64K, 68K) can read stale disk data from previously deleted
files.  If ntfs_dio_zero_range() fails, the unzeroed cluster remains
permanently mapped below initialized_size.

[Severity: Medium]
Can running synchronous writeback under exclusive
filemap_invalidate_lock inside the page-fault path cause long stalls?

When allocated clusters lie in [old_init_size, pos),
ntfs_extend_initialized_size() with flush=3Dtrue runs WB_SYNC_ALL
filemap_fdatawrite_range() and filemap_fdatawait_range() while holding
mapping->invalidate_lock exclusively and the VMA or mmap_lock read lock.
That stalls concurrent faults, reads, and writes on the inode as well as
mmap/munmap/mprotect writers on the process, and the pos <=3D i_size_read()
check also triggers it on a page-aligned EOF fault that immediately fails
with VM_FAULT_SIGBUS.

[ ... ]

> @@ -1271,7 +1306,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *des=
c)
>  			   from + desc->end - desc->start);
> =20
>  		if (NTFS_I(inode)->initialized_size < to) {
> -			err =3D ntfs_extend_initialized_size(inode, to, to);
> +			err =3D ntfs_extend_initialized_size(inode, to, to, true);
>  			if (err)
>  				return err;
>  		}

[Severity: High]
Does passing flush=3Dtrue from ntfs_file_mmap_prepare() allow synchronous
block-device writes to a frozen or read-only filesystem?

ntfs_file_mmap_prepare() runs under mmap_write_lock without
sb_start_write() or an sb_rdonly() check, and ntfs_handle_error() sets
SB_RDONLY on errors=3Dremount-ro without setting NVolShutdown().  An
mmap(MAP_SHARED) on an open O_RDWR descriptor (even with PROT_READ) will
now issue synchronous filemap_fdatawrite_range() writes and dirty MFT
records during FIFREEZE or after an error remount, breaking freeze
quiescence.  Adding sb_start_write() here is not safe either because
mmap_write_lock is already held, which would invert the lock order with
freeze_super().

[Severity: Medium]
Can eager synchronous writeback in ntfs_file_mmap_prepare() stall the
process under exclusive mmap_write_lock and cause write amplification?

vm_mmap_pgoff() holds mm->mmap_lock exclusively across
ntfs_file_mmap_prepare(), and do_mmap() keeps VMA_SHARED_BIT and
VMA_MAYWRITE_BIT set even for PROT_READ MAP_SHARED mappings on an O_RDWR
descriptor.  On a fallocate()-preallocated file, this zeroes and
synchronously flushes the entire [old_init_size, to) range under both
mmap_write_lock and mapping->invalidate_lock, stalling other threads and
causing 2x write amplification on subsequent sequential writes.
Deferring initialization to ntfs_filemap_page_mkwrite() would avoid
doing disk I/O under mmap_write_lock and skip untouched ranges.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214080449.2666=
374-1-zhanxusheng1024@gmail.com?part=3D1
