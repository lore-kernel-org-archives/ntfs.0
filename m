Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554569;
	b=Vs+OfSXRizkk4J/2kxsYjGLywadE+9XeY+DxicV8w/e4Sbsf+ircQatAySCxp2sSmmSe
	 l6ybgQxGkenz7EkoOYSpcLt6Ib+Ggnd3p6oqzh4KqFjJkXmoqe8Kc8gOKiVF+3++x8/WZ
	 SFsWCl2v51LMA1uHsur7TUbS84b0Mj9sXUWtvSwhGPutWxWKiBiaFZCJmyrAPRa0CNYcB
	 unhcLTJEO4f5zpW26N5oNnRiihYe9K6eaq0OScYyIjhZXtIpAo+RLS7/ceY1UA8RMYoZT
	 dHWQfNjDIhMExqXk38on6AFFNT7F0BKsLGYKh4qfun+N15UrhMTMkaVd1xg2MiHMw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T3FJA/Lu2/2vBc5GpTZbqKOLLgoubhPrqebuRfyfgZg=;
	b=b/YJwjAvwSLNpTLEVvbfUhB1O3ET7L9BRlTZLEoGV/BOQcgssPJAooUeiGm//CKDGLPY
	 ZYfQBojOXJiq9l2GzZ88R0RtX7s86YVLouFHGx+5b0VYzkx9aoMkdwcRG0Aisl7UE2bU3
	 6apVjLX38PY4EJqXax+GBcmDE25dFhv1NfAyAx53Hl8cxI+G4IcPP8MKh91c8PwoRdkXX
	 qlnrUSRMNmRTnaQTEEc/F1xdVKZVIkQUFR3bz87yI5G7rnYJ49ZyLWjpgCojU5yDmjPZw
	 vdQlr6d+BiIpIKQQT1C25TjtHFYZ8Da2lrHMWZ2/79nu8a+uXVE1NQqeEnzHy675ugQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgDRFyhw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F54B606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 14:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgDRFyhw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6FB1F000DA;
	Tue, 29 Dec 2026 14:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554569;
	bh=T3FJA/Lu2/2vBc5GpTZbqKOLLgoubhPrqebuRfyfgZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SgDRFyhwSE3R25uQoBoS18R6QV7slXI7JwO9O9Sw2q/oekfW/PL+T7TZBaiJ4DxoB
	 hodwi/yuiphE8K2vSPSmhY9EnxGpQ6uuivYKjU6W6YbeGREEYKY0kYFZ3DJFC3u5ZY
	 +e/sIUwl/9KMPURYRrKdBTTWXOLUglOE4GBWOVEQcaimJ/7dCrfdq8FuZkyaXIcp4B
	 91/ajH7SmK2byxiNv0AJ40wlO/Bd6RJlZtSrQSpIwbkbPSjvkOjlLlENbFD6J/B379
	 3TOMHg1nj+vuG5bC3FVuR+0rx3SNhYHD0R8YH1kOIQSFWT19eQZPFtJhFRl8pRAdVi
	 M40uwWSa3iLAA==
Message-ID: <sashiko-outbox-291642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] ntfs: zero up to a page that a shared mapping
 makes writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229141230.1692015-2-zhanxusheng1024@gmail.com>
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
 <20261229141230.1692015-2-zhanxusheng1024@gmail.com>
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
Date: Tue, 29 Dec 2026 14:29:28 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] ntfs: TOCTOU race in ntfs_filemap_page_mkwrite() with
  writeback and O_DIRECT
- [High] ntfs: missing base_ni->mrec_lock in ntfs_cluster_unallocated()
- [Medium] ntfs: asymmetric size_lock allows 32-bit torn
  initialized_size reads
- [Medium] ntfs: exclusive invalidate_lock held across I/O in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: unconditional IRQ-disabling size_lock on every write
  page fault
- [Medium] ntfs: repeated exclusive linear runlist scans in
  ntfs_cluster_unallocated()
--

commit 3bbf5518394ef79ed05bde631a22c903eb18dc01
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: zero up to a page that a shared mapping makes writable

This patch zeroes the gap between initialized_size and a faulting page in
ntfs_filemap_page_mkwrite(), stopping at the start of an unallocated
cluster and taking mapping->invalidate_lock exclusively when a cluster
larger than a page is unallocated.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ab3cf142a0055..0e68214b8af42 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> +	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
> +	init_size =3D NTFS_I(inode)->initialized_size;
> +	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);

[Severity: Medium]
Does taking size_lock here prevent torn 64-bit reads of initialized_size on
32-bit SMP kernels?

ntfs_attr_set_initialized_size() updates ni->initialized_size without
holding size_lock, and ntfs_write_da_iomap_begin_non_resident() calls it
during a concurrent write fault while only filemap_invalidate_lock_shared()
is held.  If two faults race across a 4 GiB boundary on 32-bit SMP, a torn
read can falsely see pos + PAGE_SIZE <=3D init_size, skip gap zeroing, and
advance initialized_size over unzeroed clusters, exposing stale disk data.

ntfs_file_mmap_prepare() also reads NTFS_I(inode)->initialized_size without
size_lock, invalidate_lock, or READ_ONCE().

[Severity: Medium]
Is an interrupt-disabling rwlock needed on every shared write fault?

Previously ntfs_filemap_page_mkwrite() did not touch size_lock.  Taking
read_lock_irqsave() unconditionally on the fast path disables local
interrupts and dirties cacheline 0 of struct ntfs_inode, where size_lock
shares a line with hot fields like state and vol, causing cacheline
bouncing across cores under concurrent write faults.  A lockless read (or a
seqcount like i_size_read() for 32-bit) would avoid that overhead.

> +	limit =3D 0;
> +	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
> +	    pos + PAGE_SIZE > init_size && pos < i_size_read(inode)) {
> +		unallocated =3D ntfs_cluster_unallocated(inode, pos);
> +		if (unallocated < 0) {
> +			err =3D unallocated;
> +			goto out_unlock;
> +		}
> +		/* see ntfs_init_size_limit() */
> +		limit =3D unallocated ? round_down(pos, vol->cluster_size) : pos;
> +
> +		/*
> +		 * A fault that allocates a cluster does not zero it if its page
> +		 * is the first of the cluster and past the initialized size.  A
> +		 * concurrent fault on a later page would then move the
> +		 * initialized size over the pages between, so keep it out.
> +		 */
> +		if (unallocated && vol->cluster_size > PAGE_SIZE && !exclusive) {
> +			filemap_invalidate_unlock_shared(mapping);
> +			exclusive =3D true;
> +			goto retry;
> +		}
> +	}
> +	if (limit > init_size) {
> +		ntfs_page_mkwrite_unlock(mapping, exclusive);
> +		/* lowered again meanwhile: let the fault be retried */
> +		if (extended) {
> +			sb_end_pagefault(inode->i_sb);
> +			return VM_FAULT_NOPAGE;
> +		}
> +		err =3D ntfs_emergency_state(vol);
> +		if (!err)
> +			err =3D ntfs_extend_initialized_size(inode, pos, pos, true);
> +		if (err)
> +			goto out_error;
> +		extended =3D true;
> +		goto retry;
> +	}
> +
>  	ret =3D iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
> -	filemap_invalidate_unlock_shared(mapping);
> +	ntfs_page_mkwrite_unlock(mapping, exclusive);

[Severity: Critical]
Can writeback or an O_DIRECT write race with this check and leave an
unzeroed gap or lose flushed data?

Exclusive filemap_invalidate_lock() serializes concurrent page_mkwrite
faults, but neither writeback (ntfs_writeback_range()) nor O_DIRECT writes
(ntfs_dio_write_iter()) take mapping->invalidate_lock.  Because
ntfs_cluster_unallocated() treats both LCN_HOLE and LCN_DELALLOC as
unallocated and drops ni->runlist.lock, a 64K-cluster file with a 4K
buffered write at offset 0 (initialized_size =3D 4K, VCN 0 LCN_DELALLOC)
truncated to 64K can race as follows:

CPU0 (page_mkwrite at 8K)             CPU1 (writeback of page 0)
-------------------------             --------------------------
filemap_invalidate_lock(mapping)
ntfs_cluster_unallocated()
  -> 1 (LCN_DELALLOC), limit =3D 0
                                      ntfs_writeback_range()
                                        ntfs_attr_map_cluster()
                                          allocates cluster 0, skips zeroing
                                        flushes page 0 only
iomap_page_mkwrite()
  ntfs_attr_map_cluster()
    already mapped, balloc =3D false
    skips ntfs_dio_zero_range()
  ntfs_attr_set_initialized_size(12K) <-- exposes unzeroed [4K, 8K)

This permanently exposes stale on-disk blocks in [4K, 8K) to userspace.
In the reverse order, if CPU0 allocates cluster 0 first and drops
runlist.lock and mrec_lock before whole-cluster ntfs_dio_zero_range(), CPU1
can flush page 0 before the zeroout finishes and silently overwrite page 0
with zeroes.

The same race occurs with an O_DIRECT write at offset 0 on an LCN_HOLE
cluster, since ntfs_file_write_iter() unlocks mapping->invalidate_lock
before calling ntfs_dio_write_iter().

[Severity: Medium]
Can holding filemap_invalidate_lock() exclusively across
iomap_page_mkwrite() stall unrelated readers across the whole inode?

Inside iomap_page_mkwrite(), the fault allocates clusters, runs synchronous
blkdev_issue_zeroout() in ntfs_dio_zero_range(), and waits in
folio_wait_stable().  While mapping->invalidate_lock is held exclusively,
concurrent buffered read misses in filemap_update_page() (returning -EAGAIN
for IOCB_NOWAIT), readahead, and faults at unrelated offsets on the same
inode all stall.

In addition, upgrading to exclusive before checking limit > init_size takes
the exclusive lock only to drop it immediately for
ntfs_extend_initialized_size() to re-acquire it, and exclusive is never
reset to false on retry even if another thread already allocated the
cluster.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 33b23d66a99b0..a6357f675a6d2 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -2646,11 +2646,48 @@ int ntfs_show_options(struct seq_file *sf, struct=
 dentry *root)
>  	return 0;
>  }
> =20
> +/*
> + * Is the cluster that holds @pos still without clusters on disk, a hole=
 or a
> + * delayed allocation?  Return 1 if so, 0 if not, or a negative error.
> + */
> +int ntfs_cluster_unallocated(struct inode *vi, loff_t pos)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(vi);
> +	struct runlist_element *rl;
> +	s64 lcn;
> +
> +	down_write(&ni->runlist.lock);
> +	rl =3D ntfs_attr_vcn_to_rl(ni, ntfs_bytes_to_cluster(ni->vol, pos), &lc=
n);
> +	up_write(&ni->runlist.lock);
> +	if (IS_ERR(rl))
> +		return PTR_ERR(rl);
> +	return lcn < 0;
> +}

[Severity: High]
Does ntfs_cluster_unallocated() need to hold ntfs_base_inode(ni)->mrec_lock
before calling ntfs_attr_vcn_to_rl()?

When ni->runlist.rl is NULL or the target VCN is not yet mapped,
ntfs_attr_vcn_to_rl() calls ntfs_attr_map_whole_runlist() or
ntfs_map_runlist_nolock(), which call map_mft_record(base_ni) and walk
base_ni->mrec and base_ni->attr_list without internal locking.

CPU0 (page_mkwrite)                   CPU1 (setxattr / removexattr)
-------------------                   -----------------------------
ntfs_cluster_unallocated()            mutex_lock(&base_ni->mrec_lock)
  down_write(&ni->runlist.lock)         ntfs_attrlist_entry_rm()
  ntfs_attr_vcn_to_rl()                   kvfree(base_ni->attr_list)
    ntfs_attr_lookup()
      walks base_ni->attr_list        <-- use-after-free

This can cause a use-after-free of base_ni->attr_list, torn reads of
shifted MFT attributes, or double-mapping base_ni->folio.  Taking
base_ni->mrec_lock before down_write(&ni->runlist.lock) matches the
invalidate_lock -> mrec_lock -> runlist.lock order used elsewhere in ntfs.

[Severity: Medium]
Does ntfs_cluster_unallocated() need exclusive runlist.lock and a linear
scan on every call?

ntfs_attr_vcn_to_rl() walks ni->runlist.rl linearly from the beginning, and
taking down_write(&ni->runlist.lock) unconditionally blocks concurrent
runlist readers even on sequential faults where pos =3D=3D init_size.  On an
unaligned fault into an unallocated cluster past init_size with
vol->cluster_size > PAGE_SIZE, this scan runs up to four times per fault
(twice in ntfs_filemap_page_mkwrite() before extension, once in
ntfs_init_size_limit(), and once more after retry), turning fragmented
files into quadratic work.

Using down_read(&ni->runlist.lock) with __ntfs_attr_find_vcn_nolock() on
the mapped fast path and only upgrading to down_write() on
LCN_RL_NOT_MAPPED would avoid both the contention and the linear scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229141230.1692=
015-1-zhanxusheng1024@gmail.com?part=3D1
