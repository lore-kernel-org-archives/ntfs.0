Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320574;
	b=3Jo0V1butgua7KwZmxVKBW4aYm+NFvcsDVjBt/OSESOQ+Np5dax6o359dJtBESCmkYS2
	 3vPAsoIUMX2IAjmXUspm6ncphSuKR/iOAOkL6xQ/CdUA2BXcEbV1luWCa55ajViGU7paP
	 CP1L20K7JP0sxwUQwjnmEAb5uACh++zlx1FypHHrD1+HTWvmKgjPn6/AQ4noU5iHKa2J7
	 ykFbsEy5/oa26Y7IJZDc5dbBy+Xp4IVUuRozef5rZTZvHVyjD5K2RWPlfEwGGf/R/nbqi
	 HQGBo5CzIF9BdI0bAGDDZ4YAxJ4suRICnB3IsoYtq3RGjSRlfZ5eruqdttC5nm8OABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320574;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=afDj7RCPtc5Jm1jbPDeCjh33wRbA/SK0v38xiKSgqnM=;
	b=Sn2osIK0FiL45NxgtgxnzvHYm18u4mKHPoW9oJaIh42kQwXmLPSFhWfiDFG9KEavRqs0
	 fOYB+6tqH+DhfIdIcBJs7MnuCptW5ASIExqphZQISX+QMDzRIJL6beBFWw6FBJB1acaJB
	 +SIxueUpJDTl1/VIT2zuif+TvA4OsvL/QRMJoXpM3pzJXGjEO9pCaWmHtQAveIwOz8vEX
	 B0FuVuj++gEpigBlomGuq5GJoOUkLX6BvoobP0apze45z8qFDxxgMFEiWSAsooZdUiqCo
	 ssnGc2X0g03S/LKlyqg6Qqs0J+bY3zO0X14PE/f0gHGvV/8eVkxTLiUXU1ZYtAfVl/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPtyzgnJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA88606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 07:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPtyzgnJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EFCC1F01565;
	Tue, 15 Dec 2026 07:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320574;
	bh=afDj7RCPtc5Jm1jbPDeCjh33wRbA/SK0v38xiKSgqnM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gPtyzgnJxdG8jlBcmbtctw2Zg3l1YDPpTAlcXKjY/uxkeIWPGkDAbSOhY+hyjCZ7m
	 GkTkrmQo+afOezmVeuLjoHfboC6bSMMUmTtRZ444LDytuwQkWcJmv0Mfg0CWI7wP64
	 9/2Bdwa7ct2HpAOffbrf19YfiSA4ZNvp4dJhmtdGlmcbyL43C7hN11+du26NkZ5dqq
	 gCXwm7f3hRiB3K7vcKPr+6WPhQIt9Mg6jk/ZZCP3nK+R1FAlp1sh4e2ATTsriF/scE
	 aeHZn3q7kTl3kxUbFC29htoIHsLh2PIrg/nRwTDHYHPlScRVeBoxSDp6e8MS2JKiKl
	 +D6fZjCGYMk8g==
Message-ID: <sashiko-outbox-270143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] ntfs: zero up to a page that a shared mapping
 makes writable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhan Xusheng" <zhanxusheng1024@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215072605.3052861-2-zhanxusheng1024@gmail.com>
References: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
 <20261215072605.3052861-2-zhanxusheng1024@gmail.com>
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
Date: Tue, 15 Dec 2026 07:42:53 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] ntfs: TOCTOU in ntfs_filemap_page_mkwrite() bypasses gap
  zeroing
- [High] ntfs: missing mrec_lock around ntfs_attr_vcn_to_rl() in
  ntfs_init_size_limit()
- [Medium] ntfs: unconditional size_lock rwlock in
  ntfs_filemap_page_mkwrite()
- [Medium] ntfs: asymmetric size_lock allows 32-bit torn
  initialized_size reads
- [Medium] ntfs: repeated O(E) linear runlist scans in
  ntfs_init_size_limit()
--

commit cda54abf2a573cfa0d7497e8d19fba838373f7d0
Author: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs: zero up to a page that a shared mapping makes writable

This commit extends initialized_size and zeroes the gap before
iomap_page_mkwrite() when a shared-mapping write fault lands past
initialized_size, stopping at the start of an unallocated cluster.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a041108cecf8..b3393147c962b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1229,11 +1232,54 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struc=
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

[ ... ]

> +	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
> +	init_size =3D NTFS_I(inode)->initialized_size;
> +	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);

[Severity: Medium]
Does every shared-mapping write fault need to disable local interrupts and
take ni->size_lock here?

This runs unconditionally before checking NInoNonResident() or
!NInoCompressed() and on the common pos <=3D init_size fast path.  Because
size_lock sits at offset 0 of struct ntfs_inode alongside hot read-mostly
fields, the atomic read-modify-write pair causes cacheline bouncing across
concurrent write faults, while primary writers such as
ntfs_attr_set_initialized_size() do not acquire size_lock at all.

[Severity: Medium]
Can this read of ni->initialized_size tear on 32-bit SMP kernels?

ntfs_attr_set_initialized_size() updates the 64-bit ni->initialized_size
without taking write_lock_irqsave(&ni->size_lock), and
ntfs_write_da_iomap_begin_non_resident() calls it during a concurrent
page_mkwrite under filemap_invalidate_lock_shared().

When a concurrent write fault advances initialized_size across a 4 GiB
boundary on a 32-bit kernel, a torn read here can falsely see
pos <=3D init_size, skip ntfs_extend_initialized_size(), and let
iomap_page_mkwrite() expose unzeroed clusters.  ntfs_file_mmap_prepare()
also reads NTFS_I(inode)->initialized_size without locking or READ_ONCE().

> +	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
> +	    pos > init_size && pos < i_size_read(inode)) {
> +		limit =3D ntfs_init_size_limit(inode, pos);
> +		if (limit < 0) {
> +			filemap_invalidate_unlock_shared(mapping);
> +			err =3D limit;
> +			goto out_error;
> +		}
> +	} else {
> +		limit =3D 0;
> +	}
> +	if (limit > init_size) {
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
> +
>  	ret =3D iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);

[Severity: Critical]
Can a concurrent cluster allocation race between ntfs_init_size_limit()
and iomap_page_mkwrite() and leave an intra-cluster gap unzeroed on disk?

With 64 KiB clusters, 4 KiB pages, init_size =3D=3D 64 KiB, i_size =3D=3D 4=
 MiB,
and cluster 1 [64 KiB, 128 KiB) unallocated, two concurrent write faults
both hold only filemap_invalidate_lock_shared():

CPU0 (pos =3D 64 KiB)                CPU1 (pos =3D 72 KiB)
ntfs_filemap_page_mkwrite()        ntfs_filemap_page_mkwrite()
  filemap_invalidate_lock_shared()   filemap_invalidate_lock_shared()
  pos > init_size is false           ntfs_init_size_limit() -> 64 KiB
  iomap_page_mkwrite()               limit > init_size is false
    ...                              iomap_page_mkwrite()
    ntfs_attr_map_cluster()            ...
      allocates cluster, balloc=3Dtrue
    skips ntfs_dio_zero_range()
    sets initialized_size =3D 68 KiB
                                       ntfs_attr_map_cluster()
                                         already mapped, balloc=3Dfalse
                                       skips ntfs_dio_zero_range()
                                       sets initialized_size =3D 76 KiB
                                         <-- [68 KiB, 72 KiB) unzeroed

In ntfs_write_da_iomap_begin_non_resident(), CPU0 skips
ntfs_dio_zero_range() because vcn_ofs =3D=3D 0 and end >=3D ni->initialized=
_size,
while CPU1 receives balloc =3D=3D false and skips zeroing altogether before
advancing ni->initialized_size.  Bytes [68 KiB, 72 KiB) then permanently
expose stale on-disk data.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..8eecb5e007e0b 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> +loff_t ntfs_init_size_limit(struct inode *vi, loff_t size)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(vi);
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *rl;
> +	s64 vcn =3D ntfs_bytes_to_cluster(vol, size);
> +	s64 lcn;
> +
> +	if (!ntfs_bytes_to_cluster_off(vol, size))
> +		return size;
> +
> +	down_write(&ni->runlist.lock);
> +	rl =3D ntfs_attr_vcn_to_rl(ni, vcn, &lcn);
> +	up_write(&ni->runlist.lock);
> +	if (IS_ERR(rl))
> +		return PTR_ERR(rl);
> +	return lcn < 0 ? ntfs_cluster_to_bytes(vol, vcn) : size;
> +}

[Severity: High]
Does ntfs_attr_vcn_to_rl() here need ntfs_base_inode(ni)->mrec_lock?

Neither ntfs_filemap_page_mkwrite() nor ntfs_extend_initialized_size()
holds mrec_lock.  When the runlist is unmapped or vcn resolves to
LCN_RL_NOT_MAPPED, ntfs_attr_vcn_to_rl() maps the base MFT record and
searches base_ni->mrec and base_ni->attr_list without mrec_lock, which
can race with base-inode mutations that only take mrec_lock:

CPU0                                CPU1
ntfs_filemap_page_mkwrite()         setxattr() / unlink()
  ntfs_init_size_limit()              mutex_lock(&base_ni->mrec_lock)
    down_write(&ni->runlist.lock)     ntfs_attrlist_entry_rm()
    ntfs_attr_vcn_to_rl()
      ntfs_map_runlist_nolock()
        ntfs_attr_lookup()
          reads base_ni->attr_list      kvfree(base_ni->attr_list)
            <-- use-after-free

Acquiring ntfs_base_inode(ni)->mrec_lock before
down_write(&ni->runlist.lock) matches the existing
invalidate_lock -> mrec_lock -> runlist.lock ordering.

[Severity: Medium]
Is an unconditional exclusive runlist.lock and linear scan in
ntfs_attr_vcn_to_rl() necessary on every non-cluster-aligned fault past
initialized_size?

ntfs_attr_vcn_to_rl() walks the runlist linearly from rl[0] under
down_write(&ni->runlist.lock), whereas __ntfs_attr_find_vcn_nolock()
provides a hinted or binary-search lookup under down_read().  For a
non-cluster-aligned fault into an unallocated cluster past init_size,
ntfs_init_size_limit() runs three times per fault (before extension,
inside ntfs_extend_initialized_size(), and again after goto retry),
degrading lookup cost on fragmented or sparse files to quadratic while
blocking concurrent readers and writeback on runlist.lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215072605.3052=
861-1-zhanxusheng1024@gmail.com?part=3D1
