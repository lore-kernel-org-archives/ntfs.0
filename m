Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028826;
	b=PN4MONlZbtdcAP1fl5cB6lrh27XfCCqsc3p8bL/h74M40J8kT2R+edWolamEQsHucciU
	 uAI+k11GGKCCqBo352VJzQuIfcByZjL9IK4HEJwf6LoFVQmln9TwRcZzvNf08y1jLfy+U
	 4emrFn97yBdTow1CIaGK7RIOokLADfNlay3KBob7c3U4y8/IeetDaXWwMqMvL6Dd8b4Zt
	 hZkmMhQ8WhLpH4PNzHuGVsfjug9uWAbkVadAkvjTgUNekmWHFZ5tdk9u/CWDAaTQwYrcY
	 GsK5xWPflIMv/nzaymT2DvNe7PAugKSDmstnvtNi2zxDv8F4iK9lFZpjVwyTc7e3ocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FgcFh0upFE2/JS6WZpXGGVjnFB3C9OCElw8+xFNzZdc=;
	b=h7ObcL7UswWB/rPOKh3bdSsfbw9KZDBQh48UkEuz9/SEuZRNS8ZFGKi0PMajO/DpmdHH
	 NfcFdZ8AxNjJcUp/e/f3qj+LcHEHQahU/F5KkJdfImgK8wY8sdoVzuz4IfQfV9XboJvNn
	 X41i3VDJB0Wcf9z9n+yicuGZeLnMNYnla81cmAEV+bWuKEE8LolLwCn35QynLQhMLZ4RZ
	 sDgQiiHKCurvBzNXY/JkKHSpj8inzCfbjJ0g7EcfN4y1UHRrTOxBYVk344+Q8SJzt90yg
	 HgsgowVOHQqH4zUkrtHjYmwSpPP2wrsDcL05FM6ijIuvwbenrbjDeuLeuGKr3+ThGPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcUJwdpi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7AE606A689
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcUJwdpi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59B5B1F01562;
	Fri, 11 Dec 2026 22:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028826;
	bh=FgcFh0upFE2/JS6WZpXGGVjnFB3C9OCElw8+xFNzZdc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TcUJwdpiF2aWTFpvFF4M1eTapugmr2CqjIUfFf1OG6KrFAySXKiHRRg7dYqj5LPKT
	 5we4/RnWhfiDJtzq5SFQWzh0uaB9nzZksrOB3vxVttXG3i8GlDacS7gxfmNp+sYVbV
	 KCTSMYu75MbFbdGaFWDhohdmg9lK+w0zgrgjJP3H5MKXM7TVp8Mv4mEnF4geAaatU9
	 VlRTCTCD7FwQ5knbRBxRe3XJBMJbZYgPxYSU/zF/aEVu2cjd6zXAl3wVi4gQfl+FVy
	 349UdJyMXuWs0hZsu7CwKiWOER8Bw16R3vKdIDpsHNSzsKsVi0d0YaF2q4qCpU6aw8
	 9ncFUouXIuvnA==
Message-ID: <sashiko-outbox-264691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 16/18] ntfs: write through the page cache when direct
 I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-16-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-16-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:40:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: duplicate writeback and invalidation in
  ntfs_dio_write_iter()
- [Medium] ntfs: quadratic runlist scan on fragmented IOMAP_NOWAIT
  direct writes
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
  on delalloc
--

commit dbbd797351cd4f0fdccda737d0fb1da6be1f6741
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This commit makes direct I/O writes fall back to buffered writes via -ENOTB=
LK
when hitting a hole instead of allocating clusters before data is written,
and zeroes any delalloc clusters allocated by direct I/O before exposing th=
em
in the runlist.  It also updates ntfs_dio_write_iter() to flush and
invalidate cluster-aligned edges using direct_write_fallback() and adds an
allocation pre-check for IOMAP_NOWAIT direct writes.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a430d681b87a..0c49741e9dfb3 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -805,9 +805,11 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *ioc=
b, struct iov_iter *from,
>  		goto out;
> =20
>  	if (iov_iter_count(from)) {
> -		loff_t offset, end;
> +		struct address_space *mapping =3D iocb->ki_filp->f_mapping;
> +		u32 cs =3D NTFS_I(file_inode(iocb->ki_filp))->vol->cluster_size;
> +		loff_t pos =3D iocb->ki_pos;
>  		ssize_t written;
> -		int ret2;
> +		int err;

[ ... ]

> @@ -825,22 +826,32 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *io=
cb, struct iov_iter *from,
>  		inode_dio_wait(file_inode(iocb->ki_filp));
> =20
>  		written =3D ntfs_file_buffered_write(iocb, from);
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
> +		 * not cover in the page cache: write them back with the data,
> +		 * and drop them, as direct_write_fallback() drops the rest, so
> +		 * that later direct I/O does not find them.
> +		 */
> +		if (written > 0) {
> +			loff_t start =3D round_down(pos, cs);
> +			loff_t end =3D round_up(iocb->ki_pos, cs) - 1;
> +
> +			err =3D filemap_write_and_wait_range(mapping, start, end);
> +			if (err) {
> +				iocb->ki_pos -=3D written;
> +				written =3D err;
> +			} else {
> +				invalidate_mapping_pages(mapping,
> +							 start >> PAGE_SHIFT,
> +							 end >> PAGE_SHIFT);
> +			}
>  		}
> -		invalidate_mapping_pages(iocb->ki_filp->f_mapping,
> -					 offset >> PAGE_SHIFT,
> -					 end >> PAGE_SHIFT);
> +		ret =3D direct_write_fallback(iocb, from, ret, written);

[Severity: Medium]
Does calling direct_write_fallback() here duplicate the writeback and
invalidation over the written range?

[start, end] is a cluster-aligned superset of [pos, iocb->ki_pos - 1], so
the block above has already flushed and invalidated the written range.
direct_write_fallback() then repeats filemap_write_and_wait_range() and
invalidate_mapping_pages() whenever mapping->nrpages is non-zero.

If a concurrent writeback error lands on the mapping between the two
flushes, direct_write_fallback() also rewinds iocb->ki_pos and discards the
already-persisted bytes.  The comment claiming it drops the rest is wrong
for the same reason; combining ret and written directly avoids both issues.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index c5f5dcfd80580..858fbc52c904f 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -765,7 +786,31 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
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
> +	/*
> +	 * iomap submits the bios of each mapping before it asks for the next,
> +	 * so a NOWAIT write that met a hole after the first mapping would
> +	 * return -EAGAIN with that part written, and one that met a delalloc
> +	 * run would block to allocate it.  Check the whole range first.
> +	 */
> +	end_vcn =3D ntfs_bytes_to_cluster(vol, round_up(offset + length,
> +						      vol->cluster_size));
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && flags & IOMAP_NOWAIT &&
> +	    !ntfs_range_is_allocated(ni, vcn, end_vcn)) {
> +		up_write(&ni->runlist.lock);
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Can ntfs_range_is_allocated() here cause quadratic runlist scans on
fragmented IOMAP_NOWAIT direct writes?

ntfs_file_open() sets FMODE_NOWAIT, so io_uring O_DIRECT writes enter
__iomap_dio_rw() with IOMAP_NOWAIT set on every iomap_iter() callback while
offset + length remains at the end of the full write.

A write spanning M allocated extents therefore scans the remaining runlist
M times while holding mrec_ni->mrec_lock and write-locked ni->runlist.lock,
stalling concurrent reads, page faults, and metadata operations.

Since ntfs_file_write_iter() already holds inode_lock(vi) across
ntfs_dio_write_iter(), checking ntfs_range_is_allocated() once under
down_read(&ni->runlist.lock) before iomap_dio_rw() would avoid the rescan.

[ ... ]

> @@ -780,11 +825,18 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
> +			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
> +					    NTFS_IOMAP_FLAGS_DIO), zero_new);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);
>  	if (err)
>  		return err;
> +	/*
> +	 * -ENOTBLK makes iomap wait for the bios already submitted before
> +	 * ntfs_dio_write_iter() falls back, which a NOWAIT write must not do.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn =3D=3D LCN_HOL=
E)
> +		return flags & IOMAP_NOWAIT ? -EAGAIN : -ENOTBLK;

[Severity: Medium]
Will a blocking direct write over an orphaned LCN_DELALLOC run hold
mrec_ni->mrec_lock and ni->runlist.lock across an unbounded synchronous
zeroout?

When NTFS_IOMAP_FLAGS_DIO is set, zero_new is true and max_clu_count is
uncapped (up to MAX_RW_COUNT).  Because skip_holes in ntfs_attr_map_cluster=
()
only skips LCN_HOLE, a blocking direct write over a large LCN_DELALLOC run
left by a failed writeback zeroes the whole allocation under both locks.

This stalls concurrent reads, page faults, and metadata operations on the
inode for the duration of blkdev_issue_zeroout(), and causes 2x write
amplification before direct I/O overwrites the same clusters.

Falling back with -ENOTBLK for LCN_DELALLOC as well as LCN_HOLE, or capping
max_clu_count for zeroed direct I/O allocations, would avoid the unbounded
lock hold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D16
