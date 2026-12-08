Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708493;
	b=1jqaRg+iPze8zZ0PSlyabXfJdiklCCbnwGhT25dEeVI2zrAu+2ohT8gH/thcK1AsTYxU
	 0UAbYqogwK/KZw8o/MC7aYV2bsoqqGZk0eSb9WjKF/KREJlCwd8QNQ1cigyRBDXNRRvWl
	 lzQMOBu51tebhGVtYjf2cnG5KAYRSy8Ibi08zXCFUwayHGDVZod+rL//oBqddP8+bcp/R
	 UGmQK4r3hLS015MiDcKvkDvuizLnLV7OI+UYdR8qd/EQM2ocH9Yrp/80pcDCk3FLviJ3u
	 wXsBKAnne8MDqsefgvVmhhIliatBnURb4URunFpIlhGcgq249xFmGfqzP8mHI5ZOs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8RCQ96cNiJ4w7gYIHjLhlOUAT02OAMTaMyYAiu2GhtE=;
	b=FYQdbobaVJw5j6HfJOsqvnowe0XTVnvqMNsN6mgASkW2pBF6Zwi6QgyJyWfTdamJ6uzc
	 Fk+n6Kw8CusrWcGshXuAgwqUzy9M+2FbHrGY4B7S1OymBHY6m4yYZkJ+z7BsU+kaZLayx
	 OcrjEDlY3hO+NiD8W9qfalOFf+N0ajKNo7WYAEnxWtq/wJSo6d6Z/iS+2aMRwU2gltrdj
	 hSPVMTUV3QwR8YYDh8ltW5sjyLjYSMxpeyODJ92vj+Dyo18/32Ti1qjkfzfuE+p519fjJ
	 FF8uKsXnpAh04HQSajRJjsCrkmXWrpixtvpIpH2Y4AlQgOKGAdVozN7qy98b0tS/0Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTm0edmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F75B606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 05:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTm0edmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A061F0092B;
	Tue,  8 Dec 2026 05:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708492;
	bh=8RCQ96cNiJ4w7gYIHjLhlOUAT02OAMTaMyYAiu2GhtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DTm0edmqhOod8qFmz/HgkHwNVRedLAn52jmqW3lso1uHFL17XWy5j1m06FJCpazoo
	 eNjxeCvmqyi1OY9XHfZBDKhnG+6mefoY0Spzo7RRu+kVkYKp2kCs1Fc2P5wWlY9gro
	 vbtkSFWP8QWsytn2lUEKfGF0UG46GbhEUuQLmKXcmrK1zia+eopGZlskp9S8mb7MOr
	 PR3GRJZZU/QIL5zfTzJIwv+mZPcflrGbHUzBFeigP7PQo97pGMaSCFjGAGswBxdw88
	 sakSLWz9oaMnb1sR6dqWw+gJ0BTVJY/A5tiFV3bWqBJjqh+FDlv78rFow3g8ad7q3D
	 qJBQzlVMLezuw==
Message-ID: <sashiko-outbox-255816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 16/16] ntfs: write through the page cache when direct
 I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-16-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-16-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 05:41:32 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: ntfs_dio_write_iter() clobbers partial DIO count on
  fallback error
- [High] ntfs: sub-cluster DIO hole fallback leaves edge pages unzeroed
  on disk
- [Medium] ntfs: -ENOTBLK on DIO hole blocks async IOCB_NOWAIT in
  __iomap_dio_rw()
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
--

commit 8c7c606067718539fbea804ea8b7cff2070faaa6
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This commit changes direct I/O writes in
ntfs_write_da_iomap_begin_non_resident() to return -ENOTBLK on holes so
ntfs_dio_write_iter() falls back to buffered I/O, and zeroes any remaining
delalloc allocations before exposing them in the runlist instead of zeroing
partial edge clusters afterward.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 949a1dc684906..4a648c0aa8ca7 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -718,6 +718,16 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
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

[Severity: Medium]
Can setting zero_new unconditionally for NTFS_IOMAP_FLAGS_DIO hold
mrec_ni->mrec_lock and exclusive ni->runlist.lock across an unbounded
synchronous zeroout?

Unlike writeback, direct I/O leaves max_clu_count uncapped (up to
MAX_RW_COUNT).  If a failed writeback leaves a large LCN_DELALLOC run with
no dirty folios, a subsequent O_DIRECT write enters ntfs_attr_map_cluster()
and calls ntfs_dio_zero_range() (blkdev_issue_zeroout() with
BLKDEV_ZERO_NOUNMAP) over the whole allocated run while holding both locks.

That stalls concurrent readers, page faults, and metadata or named-stream
operations on the base inode for the duration of the zeroout I/O, and
writes the clusters twice.  Returning -ENOTBLK on LCN_DELALLOC as well, or
capping max_clu_count for zeroed direct I/O allocations, would avoid this.

[ ... ]

> @@ -733,11 +743,14 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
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
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn =3D=3D LCN_HOL=
E)
> +		return -ENOTBLK;

[Severity: High]
Does returning -ENOTBLK mid-request cause ntfs_dio_write_iter() to clobber
the completed direct I/O byte count if the buffered fallback fails?

When an O_DIRECT write covers an allocated prefix followed by a hole,
__iomap_dio_rw() completes the prefix, advances iocb->ki_pos, and returns a
positive byte count with remaining bytes in from.

If the buffered fallback then fails (for example -ENOSPC from
iomap_file_buffered_write() or a writeback error from
filemap_write_and_wait_range()), ntfs_dio_write_iter() overwrites ret
unconditionally:

fs/ntfs/file.c:ntfs_dio_write_iter() {
	...
		if (written < 0) {
			ret =3D written;
			goto out;
		}

		ret +=3D written;
		end =3D iocb->ki_pos + written - 1;
		ret2 =3D filemap_write_and_wait_range(iocb->ki_filp->f_mapping,
				offset, end);
		if (ret2) {
			ret =3D ret2;
			goto out;
		}
	...
}

Returning a negative error leaves iocb->ki_pos advanced past the prefix,
skips generic_write_sync(), and passes negative ret to
ntfs_write_rollback(), which treats zero bytes as written and can zero over
or roll back data_size and initialized_size across the already-written
prefix.

Guarding the overwrite with if (!ret), as ext2_dio_write_iter() does, would
preserve the partial write count.

[Severity: Medium]
Can returning -ENOTBLK here block an asynchronous IOCB_NOWAIT direct write
inside __iomap_dio_rw()?

ntfs_file_open() advertises FMODE_NOWAIT, and ntfs_file_write_iter() lets
IOCB_NOWAIT | IOCB_DIRECT writes within ni->initialized_size proceed into
ntfs_dio_write_iter().

If such a write spans an allocated extent followed by a hole,
__iomap_dio_rw() submits an async bio for the allocated extent and then
hits -ENOTBLK on the hole, which sets wait_for_completion =3D true and slee=
ps
in blk_io_schedule() before ntfs_dio_write_iter() reaches its IOCB_NOWAIT
check.

Returning -EAGAIN when flags & IOMAP_NOWAIT is set would avoid blocking the
caller.

[ ... ]

> @@ -757,28 +770,6 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
> =20
>  	iomap->addr =3D ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
> =20
> -	if (balloc =3D=3D true) {
> -		if (flags & IOMAP_DIRECT) {
> -			loff_t end =3D offset + length;
> -
> -			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
> -					end < ni->initialized_size))
> -				err =3D ntfs_dio_zero_range(inode,
> -							  start_lcn <<
> -							  vol->cluster_size_bits,
> -							  vol->cluster_size);
> -			if (!err && lcn_count > 1 &&
> -			    (iomap->length & vol->cluster_size_mask &&
> -			     end < ni->initialized_size))
> -				err =3D ntfs_dio_zero_range(inode,
> -							  (start_lcn + lcn_count - 1) <<
> -							  vol->cluster_size_bits,
> -							  vol->cluster_size);
> -		}
> -		if (err < 0)
> -			return err;
> -	}

[Severity: High]
Without synchronous edge-cluster zeroing here, can a sub-cluster direct I/O
write into a hole leave unwritten edge pages unzeroed on disk and dirty in
the page cache?

On a volume with cluster_size > PAGE_SIZE (for example 64 KiB clusters), a
sub-cluster O_DIRECT | O_DSYNC write into a hole within
ni->initialized_size maps the cluster as LCN_DELALLOC in
ntfs_write_simple_iomap_begin_non_resident().

That calls ntfs_zero_range() to zero and dirty all pages of the cluster in
the page cache, but ntfs_dio_write_iter() then flushes and invalidates only
[offset, end], leaving the leading and trailing pages of the cluster dirty
in RAM.

When writeback maps [offset, end], ntfs_writeback_cluster_end() sees
PAGECACHE_TAG_DIRTY set on those surrounding pages, leaves *zero false, and
allocates the cluster on disk without zeroing its edge sectors.

ntfs_file_fsync() then flushes only [start, end] before persisting the MFT
record, so a crash after O_DIRECT | O_DSYNC returns can expose stale
deleted-file data in the unwritten edge sectors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D16
