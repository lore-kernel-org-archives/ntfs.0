Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704180;
	b=c6Qt4VMvLDQlwTB+mS0jzW2Qyn4NWg1bmdl3jPuMyXRF95pLNgfYT21BjyfH+AGT8wMj
	 /h4GQp5Npw85CMHHQRMmiTLA7311+XG7jywBDGo6igOzwYyWx031rnQU+piwmq0g6V+lv
	 cYb06E1AYXXZNuExhc/ABwxjTx0tAtaTUoAs2UqceQP9rSuzyAi5+Tl1lfVjhautr4uCA
	 gwbdxzbYal0D5+g/XC1dexuv0C7zxTyxWWa4bJAQDvkdOyPNrKA86BkOjStUdCWAFPNd6
	 HeyMfnZlJWDpQadlyAiQ9qmZobuHGUNBG+jsGJRmC5A564z4+83Jz4eGlH0KOQS9eXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y6I15luRx6lLjBL/AgMMtT0+oWJRx9CM04uQhfQuUDM=;
	b=lylMsnKVq/cOyGehXbgN80GunX35JccNcm5p9KvSSoTtn5gpl77AaFCibzem3NBLw5Zf
	 hEimoiWie8ehOu8iE9lweyoastY1D1O1vauM20aeEqltwAZwjOGCQy0XBnciSLtTYV36E
	 Y0Nl5Ya4tL/3qpHnubKcPsqpJosFIOKOwbWLhXS81F4zMjZla/wBqJL+UCD1Q+HkzYAX4
	 KyxxKdQi7VL1dl1cY9whsDg/hUP7mFNpPP9vjJHuBuwB+nos1xD1cdichjdhB4Obz/GHp
	 c3UhnJCo2ptAE3rXhUz+DJqJC/4zX+igpA5oDrZJB61xCTdWjlmCpSt4fPSUDtJ1WJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1zAJ2DO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C947606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1zAJ2DO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9801F0092B;
	Tue,  8 Dec 2026 04:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704179;
	bh=y6I15luRx6lLjBL/AgMMtT0+oWJRx9CM04uQhfQuUDM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y1zAJ2DOarpEGfy9SpLdFOfmSLBulQix/hyTgEIRFp6gx7HTj4+mEUpNTDNORAh+T
	 B75LbHGVFhw4y9lcnXZjaqs1xNXbvh9D+Bu+RzJ74UIoVZy04V0U1UDlKD72ILlwet
	 awQKYsjPRR+/0Mu2kjhtzhCJneZkYlGumhmPbHl+JNBLDvPnb7k0AC1ErJlhE1Lycy
	 +sIC52jfN2h0q6dXaIjBS8EOjAv/9QWulbnmyvYV7KgJq+UMPf6WRhGKeOmRePjGRt
	 a6if+NASpcwl7/VkoVSZaAMMb0fFa0ypVR6R8Md1ROe52OSqRzOyoceckO0CyJy56R
	 m6y+6tYq+jbxw==
Message-ID: <sashiko-outbox-255742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ntfs: zero up to a page that a shared mapping makes
 writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208034021.349671-1-zhanxusheng1024@gmail.com>
References: <20261208034021.349671-1-zhanxusheng1024@gmail.com>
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
Date: Tue, 08 Dec 2026 04:29:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: ntfs_file_mmap_prepare() runs sync writeback under
  mmap_write_lock
- [Medium] ntfs: unlocked 64-bit initialized_size read can tear on
  32-bit SMP
- [Medium] ntfs: ntfs_filemap_page_mkwrite() sync writeback and
  full-tail eviction
- [Medium] ntfs: filemap_check_wb_err() leaves ERRSEQ_SEEN clear,
  wedging mmap/mkwrite
--

commit 43795afbe46c252841fb3ac899bdb4efbca050fe
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: zero up to a page that a shared mapping makes writable

This commit zeroes and writes back the uninitialized gap before a shared
mapping write fault or mmap() advances initialized_size, and checks
i_size under the invalidate lock before extending initialized_size.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 31ff35176e05b..4183e8cbf5431 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1195,6 +1196,22 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct=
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
> +	if (NInoNonResident(NTFS_I(inode)) &&
> +	    pos > NTFS_I(inode)->initialized_size) {

[Severity: Medium]
Can this unlocked 64-bit read of ni->initialized_size tear on 32-bit SMP?

Another thread in ntfs_filemap_page_mkwrite() ->
ntfs_write_da_iomap_begin_non_resident() ->
ntfs_attr_set_initialized_size() can store a new 64-bit initialized_size
without holding ni->size_lock.

If initialized_size crosses 4 GiB (0x00000000_fffff000 ->
0x00000001_00000000) and this load sees the new high word with the old
low word, pos > initialized_size falsely evaluates to false, skipping
gap zeroing and exposing stale disk data (and is a data race on 64-bit).

Synchronizing this check and ntfs_attr_set_initialized_size() with
ni->size_lock (as __ntfs_extend_initialized_size() does when reading) or
using atomic64 would prevent the torn read.

> +		err =3D -EIO;
> +		if (!NVolShutdown(NTFS_I(inode)->vol))
> +			err =3D ntfs_extend_initialized_size(inode, pos, pos, true);
> +		if (err)
> +			goto out_error;
> +	}

[Severity: Medium]
Does calling ntfs_extend_initialized_size() with flush=3Dtrue here regress
page-fault scalability on forward-strided shared write faults?

__ntfs_extend_initialized_size() takes mapping->invalidate_lock
exclusively and calls truncate_pagecache_range(vi, old_init_size,
max(i_size, new_size) - 1), zapping shared PTEs and evicting clean tail
pages past pos (O(N^2) teardown and refault churn over N strided faults).

That truncate also evicts vmf->page itself, so iomap_page_mkwrite() ->
folio_mkwrite_check_truncate() sees !folio->mapping and returns
VM_FAULT_NOPAGE, forcing a full fault retry.

It also runs filemap_fdatawrite_range() (WB_SYNC_ALL) and
filemap_fdatawait_range_keep_errors() under exclusive invalidate_lock
without checking did_zero from iomap_zero_range(), stalling the fault on
synchronous disk writeback whenever allocated clusters lie in the gap.

[ ... ]

> @@ -1237,7 +1254,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *des=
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
Will passing flush=3Dtrue here stall mmap() on synchronous disk writeback
while holding mm->mmap_lock for write?

vm_mmap_pgoff() holds mmap_write_lock_killable(mm) across do_mmap() ->
ntfs_file_mmap_prepare(), and ntfs_extend_initialized_size() adds
exclusive mapping->invalidate_lock around filemap_fdatawrite_range() and
filemap_fdatawait_range_keep_errors().

On a fallocate()-preallocated file mapped MAP_SHARED with an O_RDWR fd
(including PROT_READ, since do_mmap() keeps VMA_MAYWRITE_BIT set), this
stalls all threads needing mm->mmap_lock and all faults on the inode for
full-range writeback, and causes 2x write amplification on population.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 3aac1d7d310f8..c0cce6a564345 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2620,6 +2621,12 @@ static int __ntfs_extend_initialized_size(struct i=
node *vi,
>  		goto out;
> =20
>  	if (!NInoCompressed(ni)) {
> +		/*
> +		 * Sample before zeroing: another flush of the range, such as
> +		 * a direct read, can clear AS_EIO before this one checks it.
> +		 */
> +		errseq_t since =3D filemap_sample_wb_err(vi->i_mapping);
> +
>  		/*
>  		 * Zeroing skips holes, so discard cached uninitialized bytes
>  		 * before making them visible to writes or shared mappings.
> @@ -2634,6 +2641,23 @@ static int __ntfs_extend_initialized_size(struct i=
node *vi,
>  					       &ntfs_iomap_folio_ops, NULL);
>  			if (err)
>  				goto out;
> +			/*
> +			 * A direct read that is not excluded by i_rwsem and has
> +			 * already flushed the page cache would read the gap from
> +			 * disk once the initialized size covers it.
> +			 */
> +			if (flush) {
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
>  	}

[Severity: Medium]
Can filemap_check_wb_err() here permanently wedge subsequent shared
mmap() and page_mkwrite() calls after a transient writeback error?

filemap_sample_wb_err() returns 0 whenever ERRSEQ_SEEN is clear in
mapping->wb_err, and filemap_check_wb_err() checks without setting
ERRSEQ_SEEN.  After any transient -ENOSPC or -EIO with no intervening
fsync(), it keeps returning that stale error even when writeback succeeds.

__ntfs_extend_initialized_size() then returns without advancing
initialized_size or marking the error seen.  Later MAP_SHARED mmap() and
page_mkwrite() calls past initialized_size on that inode, even on fresh
fds, fail indefinitely until an explicit fsync() or inode eviction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208034021.3496=
71-1-zhanxusheng1024@gmail.com?part=3D1
