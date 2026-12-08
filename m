Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759426;
	b=BSRUMV/Y49dj8vRLQvRHirSnOdcKCKCPaoYvCQ7aGZfGfGs0Plc0TvKugfvtakJ91rMo
	 YcsmOsugDwuq9oyK7POUy/K/rXSj2OdYu3RNCgJ16Nz0gCfsTglOWVFArJ3Y0Z/yL9nrt
	 2Nv0ulHUXLO9yyebmyppaeVP5HJ/TuYSCGs75OVC65zp+H8ONJgW6vlJrbWL+eThRFhcH
	 +erMq15vj0O+LxI/IHbsdy5jJtHthIUt1L6ffTlUffnxjN3Nq18ScobyB2DdDk0cBM6qY
	 5DzDUo2of/PDXXavhbfPkdQS6UrrOAe8bpdefOuvL9Q3LEESkDWPraxl78To6tgI+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Jss87GPaS3QAsgTgL1e3eNudafWSYkHd4gjVcKpTkQ=;
	b=p5cfhQZFqCgCmEzZkj3/zS5Blv0OeXO8nywwQFuQyM6X6vjjTlU+0XL3hkQ6Bz7Oe/Vi
	 2uSfAtcBu4F1PYPAqzL62XnHG6SOEyLiMRTNKmw/4LxIZmLomP+LdzIZrG03vOXY8G3tI
	 06Dq0xDwN8xNo9M065jSxQM/FbgwcK2SGp6xvHF1NHF766KCckfbNNWYHpi3xVIKmAmuX
	 bkS1xErJ6rkVEOPg75NCBf490ZTSGEl0svcyhc1QDiOo/akwVr9cpjcOxIfV7eL+OEdiS
	 xWyeh6pyXYup+z3B1Srn1gLH+3ertus6+CUWib5SfebZpBlLRwPRYA0gJcWQm1I2DWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwULndel;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD9F606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwULndel
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05A561F0092B;
	Tue,  8 Dec 2026 19:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759426;
	bh=9Jss87GPaS3QAsgTgL1e3eNudafWSYkHd4gjVcKpTkQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fwULndelOTYjtxvwHzQlcYkJ2VnUxu0xv/oQPS9lzRmAO05+XJIkUR76vm0hIL10w
	 2dlogIdfTmjZla4vqL8Z+JgrgYcetv0fFm+CqWYz/wXa3Cs6/nO4R/p0qFf4RkKaeG
	 2yK6/3C843sqapS7SYrp7j5LR7v//Pab8IZBTXX8rEVKyrdDk+QWK1UW/Jmp/1WNzU
	 BAfFB/Sra//gwF/YGadACuRWusro5z00TGyquniQVYs14exfVE/oDYLuaQDsGpTVYQ
	 otckOc7PsJHbaItqLAbTqAgCLIV04rB9Upb9oN7d0x2aXiB9n8r4Q6pAVVcse3LFvC
	 cFLWo+1RWVnOQ==
Message-ID: <sashiko-outbox-257361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 16/17] ntfs: write through the page cache when direct
 I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-16-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-16-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:50:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: IOMAP_NOWAIT DIO submits prefix BIOs before returning
  -EAGAIN on hole
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
- [Medium] ntfs: ntfs_dio_write_iter() double-flushes and leaves edge
  pages cached
--

commit 8453353fd0bc6a321000c3fbd0f64fbf7c8d987e
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This commit stops direct I/O from allocating clusters for holes by
returning -ENOTBLK (or -EAGAIN for NOWAIT) from
ntfs_write_da_iomap_begin_non_resident() and falling back to buffered
writes via direct_write_fallback().  It also enables full-extent zeroing
inside ntfs_attr_map_cluster() for direct I/O allocations of delalloc
runs.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 8454acef4cd39..c67a66eec82e3 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -801,22 +802,21 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *io=
cb, struct iov_iter *from,
>  		written =3D iomap_file_buffered_write(iocb, from,
>  				ntfs_write_iomap_next, &ntfs_iomap_copy_ops,
>  				NULL);
> -		if (written < 0) {
> -			ret =3D written;
> -			goto out;
> -		}
> -
> -		ret +=3D written;
> -		end =3D iocb->ki_pos + written - 1;
> -		ret2 =3D filemap_write_and_wait_range(iocb->ki_filp->f_mapping,
> -				offset, end);
> -		if (ret2) {
> -			ret =3D ret2;
> -			goto out;
> +		/*
> +		 * The write zeroed the parts of its edge clusters that it does
> +		 * not cover in the page cache: write them back with the data.
> +		 */
> +		if (written > 0) {
> +			loff_t start =3D round_down(pos, cs);
> +			loff_t end =3D round_up(iocb->ki_pos, cs) - 1;
> +
> +			err =3D filemap_write_and_wait_range(mapping, start, end);
> +			if (err) {
> +				iocb->ki_pos -=3D written;
> +				written =3D err;
> +			}
>  		}
> -		invalidate_mapping_pages(iocb->ki_filp->f_mapping,
> -					 offset >> PAGE_SHIFT,
> -					 end >> PAGE_SHIFT);
> +		ret =3D direct_write_fallback(iocb, from, ret, written);

[Severity: Medium]
Does calling direct_write_fallback() after filemap_write_and_wait_range()
flush the written range twice and leave the zeroed edge-cluster pages
cached?

direct_write_fallback() runs filemap_write_and_wait_range() again over
[pos, iocb->ki_pos - 1] and only invalidates that sub-range.  When
cluster_size exceeds PAGE_SIZE and the write is not cluster-aligned,
edge-cluster pages zeroed by ntfs_zero_range() stay resident in mapping.

Those leftover pages cause later IOCB_NOWAIT direct writes to adjacent
sub-cluster offsets to fail with -EAGAIN in filemap_invalidate_pages(),
and keep mapping->nrpages non-zero so iomap_dio_done() punts later async
direct-write completions to s_dio_done_wq.

Handling the writeback, error rollback, and invalidate_mapping_pages()
over [start, end] once in ntfs_dio_write_iter() would avoid both issues.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 4b49ea43288c8..a43cb1b315c8c 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -742,6 +742,16 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  	zero_new =3D (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
>  		    (offset | length) & vol->cluster_size_mask) ||
>  		   ntfs_iomap_flags & NTFS_IOMAP_FLAGS_ZERO_NEW;
> +	/*
> +	 * Direct I/O does not fill holes: the new clusters would be in the
> +	 * runlist, readable by buffered reads, page faults and splice(),
> +	 * before the data reaches them.  ntfs_dio_write_iter() writes the
> +	 * rest of the request through the page cache instead.  It can still
> +	 * allocate a delalloc run whose folios are gone (writeback failed to
> +	 * allocate it), so zero what it allocates before the runlist shows it.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO)
> +		zero_new =3D true;
>  	down_write(&ni->runlist.lock);

[ ... ]

> @@ -757,11 +767,18 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
> +			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
> +					    NTFS_IOMAP_FLAGS_DIO), zero_new);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);

[Severity: Medium]
Can setting zero_new =3D true here hold mrec_ni->mrec_lock and write-locked
ni->runlist.lock across an uncapped synchronous zeroout?

ntfs_write_da_iomap_begin_non_resident() computes max_clu_count from the
full direct I/O length, and skip_holes only skips LCN_HOLE, not
LCN_DELALLOC.  A large direct write hitting an orphaned LCN_DELALLOC run
calls ntfs_dio_zero_range() over the entire allocation under both locks.

That stalls concurrent reads, page faults, and metadata operations on the
inode for the duration of the zeroout I/O and writes the clusters twice
before direct I/O overwrites them.

Returning -ENOTBLK (or -EAGAIN for IOMAP_NOWAIT) for LCN_DELALLOC as
well, or capping max_clu_count for zeroed direct I/O allocations, would
avoid an unbounded lock hold.

>  	if (err)
>  		return err;
> +	/*
> +	 * -ENOTBLK makes iomap wait for the bios already submitted before
> +	 * ntfs_dio_write_iter() falls back, which a NOWAIT write must not do.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn =3D=3D LCN_HOL=
E)
> +		return flags & IOMAP_NOWAIT ? -EAGAIN : -ENOTBLK;

[Severity: High]
Can an IOMAP_NOWAIT direct write submit BIOs for an allocated prefix
before hitting a hole and returning -EAGAIN?

ntfs_write_da_iomap_begin_non_resident() clamps iomap->length to the
first allocated run without checking under IOMAP_NOWAIT that it covers
the full write.  A NOWAIT write within initialized_size spanning an
allocated prefix and a hole submits prefix BIOs, then returns -EAGAIN.

For a normal io_uring O_DIRECT write (which tries IOCB_NOWAIT first),
__iomap_dio_rw() returns -EIOCBQUEUED and drops inode_lock().  On prefix
BIO completion with -EAGAIN, __io_complete_rw_common() reissues the full
write via io-wq, which can clobber a concurrent write to the prefix.

Synchronous pwritev2(..., RWF_NOWAIT) also blocks waiting for the prefix
BIO because wait_for_completion is true for sync kiocbs.  In both cases,
iomap_dio_complete() skips post-DIO page cache invalidation and ki_pos
advancement because dio->error is -EAGAIN, despite writing to disk.

Checking under IOMAP_NOWAIT that the allocated run spans the full length
before returning a mapping, as xfs_direct_write_iomap_begin() does, would
prevent submitting prefix BIOs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D16
