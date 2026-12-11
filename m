Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996765;
	b=dBlXVY+tVMcZyHvWp4bimGXk+3t3f+2VVZAMF60w76Lc7WBwBTTyDatRJDB6dEhXbKRs
	 aURb80nw1pZMmA9iMo6A+p0qIkVRGw7JD9t9Sj5NnpDMHqkAvRASms9Jl/AAaLSCtaRd8
	 Gxnnd0CSSIy1fDOFAjDVaPvXaV/FnFNviZBvzRnIkz23f7RDu2GaNJTb654zMU/QjT7Ab
	 VvigBZTiAA5oYpUErVGPzzFWzDUBF+UxkkKbsFfX7FAuVRNUXO3JzeEpSil7v4RN413Ys
	 ZVOghtfN8xAulUd/lCbb3aGihiaT07bCbVOi8OeUvfg9JVXB/Yavl16imDmbp0gsPcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bemNXQx/XJatBToFTWGkwbpKIQnb1mrhQpUvY09II1Y=;
	b=P3Fntrz7pV6EcE/IfOq7/+IBXo49wudA80EQex+fQLNSMpd5RGFpfii3cVDBhZoHRi5c
	 4qm1yZZv7lGgkktYdj90dpf4hPV0SacuYNqo84bG5YubJWnWUHrkCEkLkzu1jC0Og9/NI
	 r7ngk4zcXu1G949X3umvckgMYlbdSOO8qcYVRTfpB69Q/r8HNGF0l9tgKXQ6CQzqD+L8X
	 wkDdG9OlXCo0HQb8f8uNdLHbRUfAwTTRGCNheO50NyMZorhiH8LBbHYdCBmqA7SHEBYh9
	 Ne99EJ4GPo17mYczgZ7tsP4lSvhNQHIMdoTsTzIFklsSLu6SSfD7yIwVDVnPUPy7tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfQxjmxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F63606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 13:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfQxjmxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9591F0093B;
	Fri, 11 Dec 2026 13:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996765;
	bh=bemNXQx/XJatBToFTWGkwbpKIQnb1mrhQpUvY09II1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WfQxjmxTzIY7LJFE6k7FYPtmxPY+8UxmsfYe6aGQ39es/OAiL7N7OS2g3mzaH+ibl
	 F4+rCKVjAlx5fflwqDjrqEcf21VHYBeWGTE3sEUA8NCjD+2HWIXwEOsblmnZCEYE+g
	 2pFqm1byQkmKc/4xEp40Ipi9p/CL8sbfngusHpvZaSlYxK3vh6BGwbjvwwjgd9OGFi
	 982Anul1AYPLXJB963ACRu+Dfatu6kS/vG7X5E3Q+SzYBF5L6w1e12jdPmu6d6W6Ui
	 XtGVvou9zprZD5AWb+g8FYJqsjvR9BlhuKF054fuIYvkngxLfqV4PThsyU1RsoxV2x
	 9RFiukvxjZ7Yg==
Message-ID: <sashiko-outbox-263552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/18] ntfs: write through the page cache when direct
 I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-16-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-16-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 13:46:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: redundant writeback and page invalidation in
  ntfs_dio_write_iter()
- [Medium] ntfs: quadratic runlist scan on fragmented IOMAP_NOWAIT
  direct writes
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
  on delalloc
- [Medium] ntfs: clearing IOCB_DIRECT in ntfs_dio_write_iter() breaks
  rollback flush
--

commit e066719ab3280ce49da610e397d8f9fe66eda2d2
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This patch makes direct I/O return -ENOTBLK (or -EAGAIN for NOWAIT) when
hitting a hole so that ntfs_dio_write_iter() falls back to buffered writes
instead of exposing uninitialized clusters in the runlist.  It also zeroes
clusters allocated for orphaned delalloc runs before mapping them and updat=
es
the buffered fallback path to flush cluster-aligned edges and use
direct_write_fallback().

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 9aa868e02148d..6b081689ea8c4 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -784,9 +784,11 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *ioc=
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
> =20
>  		if (iocb->ki_flags & IOCB_NOWAIT) {
>  			if (!ret)
> @@ -794,7 +796,6 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *iocb=
, struct iov_iter *from,
>  			goto out;
>  		}
> =20
> -		offset =3D iocb->ki_pos;
>  		iocb->ki_flags &=3D ~IOCB_DIRECT;

[Severity: Medium]
Does clearing IOCB_DIRECT here cause ntfs_write_rollback() to skip flushing
the zeroed tail on a short or failed direct write?

Because direct writes hitting a hole now enter this fallback, a short write
or error reaches ntfs_write_rollback() with IOCB_DIRECT cleared, skipping i=
ts
filemap_write_and_wait_range() over the zeroed preallocated range above
initialized_size.  Writeback errors on those zeroed blocks then go undetect=
ed
instead of rolling back ni->initialized_size, and an O_DIRECT | O_SYNC short
write can persist the elevated initialized_size while the zeroed tail is
still only dirty in the page cache.

Nothing in the buffered fallback path checks IOCB_DIRECT, so leaving it set
(or passing the original flag to ntfs_write_rollback()) avoids this.

>  		/*
> @@ -804,22 +805,27 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *io=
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
>  	}

[Severity: Medium]
Does calling direct_write_fallback() here duplicate the writeback and
invalidation just performed on [start, end]?

Because [start, end] is cluster-aligned, it is already a superset of [pos,
iocb->ki_pos - 1].  Calling direct_write_fallback() on success rescans the
range in invalidate_mapping_pages() and, whenever any other page of the file
is cached (mapping->nrpages !=3D 0), repeats filemap_write_and_wait_range().
An unrelated async writeback error recorded in between would also cause
direct_write_fallback() to rewind iocb->ki_pos and drop the already-flushed
bytes.

Since the error rewind and wider flush/invalidation are already done above,
combining ret and written directly avoids the redundant pass.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index d2351b0ab9f44..2c5808e0616f8 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -749,7 +770,31 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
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
Does calling ntfs_range_is_allocated() up to end_vcn here turn a fragmented
NOWAIT direct write into an O(M^2) runlist scan under exclusive locks?

iomap_iter_advance() keeps offset + length at the end of the write while
ntfs_attr_map_cluster() maps one contiguous run per iteration.  Because
ntfs_file_open() advertises FMODE_NOWAIT, standard io_uring O_DIRECT writes
hit this path on every extent while holding mrec_ni->mrec_lock and exclusive
ni->runlist.lock, scanning M * (M + 1) / 2 runlist entries across M extents
and stalling concurrent reads and page faults.

Checking ntfs_range_is_allocated() once under down_read(&ni->runlist.lock)
before entering iomap_dio_rw() would avoid the quadratic rescan.

[ ... ]

> @@ -764,11 +809,18 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
> +			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
> +					    NTFS_IOMAP_FLAGS_DIO), zero_new);

[Severity: Medium]
Can a blocking direct write over a large orphaned delalloc run hold
mrec_ni->mrec_lock and exclusive ni->runlist.lock across an unbounded
synchronous zeroout?

max_clu_count is derived from the full request length with no upper cap,
zero_new is unconditionally true for NTFS_IOMAP_FLAGS_DIO, and skip_holes in
ntfs_attr_map_cluster() only skips LCN_HOLE, not LCN_DELALLOC.  Hitting a
large LCN_DELALLOC run left by a prior writeback failure allocates it and
runs ntfs_dio_zero_range() -> blkdev_issue_zeroout(..., BLKDEV_ZERO_NOUNMAP)
over the entire extent under both locks, stalling concurrent reads, page
faults, and metadata operations on the inode while writing the blocks twice.

Returning -ENOTBLK for LCN_DELALLOC as well, or capping max_clu_count for
zeroed direct I/O allocations, would avoid the unbounded lock hold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D16
