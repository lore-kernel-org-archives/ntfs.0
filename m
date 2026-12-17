Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498815;
	b=uOUj0sErv9sn76hpevW0F32Sby89I7WfbUEEc49uGK2ZIgTRfrx4xD2+xMcKwwFVD/K9
	 nq9tZAiMsPANPkuU//RC9LLN9j0uGG/WvMabq0e/FwXx5KSKO1GoPbNB56ami9LOUr2kV
	 hySbbWZi8C1EsBhknDNFUHmcdd8uaNqwTbr+nmdTJaHr17cBD4y9giad1eYBLcA+oxfX4
	 CX0EqJeDVuS89UxXhxe5/+bz5oliXzqZinusKwVWjxvEPuiMeVTSdhIzIsE3gazO6BQ6v
	 em4zic423IoS7w7stQ+W597hVLtxD5xjHaxQJQUbRK3KBb4Dyiox2ZCIEdwTeBF6IeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z3vtL+BPaRIqxWtvHRDh+6HYJxDORnxKVeNf6J3ptMw=;
	b=lTJlLlV/boh792cNY2T1M5NRAqcgmPFtZG/BNn35eh1bNPU7f0FwQlAwq4320IWpTI1O
	 RJS7hedkhwL+FKRMQBAVpE2ROMgFwtx5r4dkCeRr8MNKHkEDIwrcFYaDb8VEXf3xu3L3p
	 zLteQFU6dthu61UfTY1bGFBno28KW5VYyJgloSkx63gFFVETDbalLNGoIwqpjga+aJ/vF
	 tRrPyW9R4CgzaiKT0UZR9JPguottiWDwFYo1b/t2KQl/krajHFkxMlH+FtxdZ2y4msqfu
	 V6fIr85Bxac0U/cfSIrLFmBOca/aAsQIJL47r2YEtuUaI2eQ1Yr1LLC6QIDJjDK9Tng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVNOa1co;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AD3606A329
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 09:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HVNOa1co
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C091F01566;
	Thu, 17 Dec 2026 09:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498815;
	bh=z3vtL+BPaRIqxWtvHRDh+6HYJxDORnxKVeNf6J3ptMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HVNOa1corYts8O4eaCxYbPn7z4p2kIoWkWOBFlbLPCytWPjfAq4BMYAxjw8FUkPdy
	 4A2ZnYaDTRImRZwsj6UUZFWfMIj0YVWzw2TQtxNsi5hjzOvujcGWjEza3FhUa5gP4K
	 ZK2X9792LUXe0g42q59QlR9kjG4L1QD7pp5CrOyOgfAMkjhnVFFqmH/ZCOp8kKZBs1
	 NQ46TeripI+dQOxFO0RLQdLp1RxltwzbUC8penvvX7PBQYvkine5NkXX60yidKDJkV
	 ouJ6T/VL6WHTHTxJDQIczY/lYv8tEeyAJ+Ml9ufH6txO5OQ2EZPj+/u+jrRtnZSYa0
	 MzwJJSDExHH4g==
Message-ID: <sashiko-outbox-274870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/7] ntfs: read initialized_size under size_lock in
 the iomap paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217085822.1713956-4-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
 <20261217085822.1713956-4-zenghongling@kylinos.cn>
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
Date: Thu, 17 Dec 2026 09:13:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: stale initialized_size snapshot widens tail-cluster
  zeroing TOCTOU
- [Medium] ntfs: per-folio size_lock acquisition in
  ntfs_iomap_read_end_io() loop
- [Medium] ntfs: per-folio read_lock_irqsave(&ni->size_lock) overhead on
  hot iomap paths
- [Low] ntfs: missing Fixes trailer for commit 8b4064e6146e in aops.c
  hunk
--

commit e5a36e007d99c513bf37a3b015c4bf502c1a11a5
Author: Hongling Zeng <zenghongling@kylinos.cn>

> ntfs: read initialized_size under size_lock in the iomap paths
>
> The iomap read paths read ni->initialized_size without size_lock.
> ntfs_read_iomap_begin_non_resident() reads it twice in the length
> adjustment condition and once more in round_up(), so a concurrent
> update in between lets the condition pass with one value while the
> length is computed from another, which can yield a length matching
> neither boundary.
>
> Read initialized_size once under size_lock in the resident clamp,
> the non-resident unwritten mapping, the length adjustment,
> ntfs_iomap_put_folio_non_resident() and the bio completion path
> ntfs_iomap_read_end_io(), so each decision is made on one value.
> In ntfs_read_iomap_begin_non_resident() the unwritten mapping
> decision and the length adjustment share that snapshot, so the type
> and the length of a mapped extent cannot be decided against different
> initialized_size boundaries.
>
> The buffered write and direct I/O paths read initialized_size
> unlocked too, when deciding whether the head or the tail of a newly
> allocated cluster has to be zeroed first. The mmap write fault path
> can extend initialized_size while holding neither the inode lock nor
> the MFT record lock, so snapshot the field under size_lock there as
> well.
>
> Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
> Reported-by: Hyunchul Lee <hyc.lee@gmail.com>
> Link: https://lore.kernel.org/r/awfxvg7w_i49JxBv@hyunchul-PC02
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

[Severity: Low]
While b041ca562526 ("ntfs: update iomap and address space operations")
introduced fs/ntfs/iomap.c, ntfs_iomap_read_end_io() in fs/ntfs/aops.c
was added later with the unlocked initialized_size read.  Should this
also include:

  Fixes: 8b4064e6146e ("ntfs: zero out stale data in straddle block beyond =
initialized_size")

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4d..82d3ebbc0972b 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -24,10 +24,13 @@ static void ntfs_iomap_read_end_io(struct bio *bio)
>  	bio_for_each_folio_all(iter, bio) {
>  		struct folio *folio =3D iter.folio;
>  		struct ntfs_inode *ni =3D NTFS_I(folio->mapping->host);
> +		unsigned long flags;
>  		s64 init_size;
>  		loff_t pos =3D folio_pos(folio);
> =20
> +		read_lock_irqsave(&ni->size_lock, flags);
>  		init_size =3D ni->initialized_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
>  		if (pos + iter.offset < init_size &&
>  		    pos + iter.offset + iter.length > init_size)
>  			folio_zero_segment(folio, offset_in_folio(folio, init_size),

[Severity: Medium]
Can ni->initialized_size be read once before bio_for_each_folio_all()
instead of taking ni->size_lock on every folio?

All folios in an iomap read bio belong to the same ntfs_inode, and
iomap_read_alloc_bio() packs up to 256 4 KiB folios into a single
readahead bio.  Taking read_lock_irqsave(&ni->size_lock, flags) inside
the loop runs up to 256 interrupt save/restore cycles and 512 queued
rwlock atomic operations per bio completion, dirtying and bouncing the
first cacheline of struct ntfs_inode where size_lock shares space with
hot read-mostly fields such as state, flags, mft_no, and vol.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 2635278535194..3f470157e9ff0 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -17,11 +17,14 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  {
>  	struct ntfs_inode *ni =3D NTFS_I(inode);
>  	unsigned long sector_size =3D 1UL << inode->i_blkbits;
> +	unsigned long flags;
>  	loff_t start_down, end_up, init;
> =20
>  	start_down =3D round_down(pos, sector_size);
>  	end_up =3D (pos + len - 1) | (sector_size - 1);
> +	read_lock_irqsave(&ni->size_lock, flags);
>  	init =3D ni->initialized_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> =20
>  	if (init >=3D start_down && init <=3D end_up) {
>  		if (init < pos) {

[Severity: Medium]
Does taking read_lock_irqsave(&ni->size_lock, flags) on every folio
regress buffered write throughput and mixed read/write scalability?

iomap_write_iter() -> __iomap_put_folio() invokes this callback once per
4 KiB folio, so a 1 MiB buffered write now executes 256 interrupt
save/restore pairs and 512 queued rwlock atomic operations on the first
cacheline of struct ntfs_inode.  The same per-lookup locking is added to
ntfs_read_iomap_begin_non_resident().  Since these paths only need a
single 64-bit scalar snapshot, a lockless helper like i_size_read()
(using smp_load_acquire() on 64-bit and a seqcount on 32-bit) would
avoid the lock overhead and cacheline bouncing.

[ ... ]

> @@ -627,16 +645,21 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  		if (flags & IOMAP_DIRECT ||
>  		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
>  			loff_t end =3D offset + length;
> +			loff_t initialized_size;
> +
> +			read_lock_irqsave(&ni->size_lock, irqflags);
> +			initialized_size =3D ni->initialized_size;
> +			read_unlock_irqrestore(&ni->size_lock, irqflags);
> =20
>  			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
> -					end < ni->initialized_size))
> +					end < initialized_size))
>  				err =3D ntfs_dio_zero_range(inode,
>  							  start_lcn <<
>  							  vol->cluster_size_bits,
>  							  vol->cluster_size);
>  			if (!err && lcn_count > 1 &&
>  			    (iomap->length & vol->cluster_size_mask &&
> -			     end < ni->initialized_size))
> +			     end < initialized_size))
>  				err =3D ntfs_dio_zero_range(inode,
>  							  (start_lcn + lcn_count - 1) <<
>  							  vol->cluster_size_bits,

[Severity: High]
Does reusing the pre-I/O initialized_size snapshot in the tail-cluster
check widen the race with concurrent page_mkwrite() and risk exposing
unzeroed disk blocks?

At this point mrec_lock, runlist.lock, and filemap_invalidate_lock have
all been dropped, so dropping size_lock right after the read does not
serialize against ntfs_filemap_page_mkwrite().  Reusing that snapshot
after ntfs_dio_zero_range() holds the race open across blocking I/O on a
volume with cluster_size > PAGE_SIZE (for example, 16 KiB clusters):

CPU0 (direct write, 4 KiB..24 KiB)   CPU1 (mmap write fault at 28 KiB)
ntfs_write_da_iomap_begin_non_resident()
  allocate clusters 0 and 1
  initialized_size =3D 24 KiB
  ntfs_dio_zero_range(cluster 0)
    [blocks on I/O]
                                     ntfs_filemap_page_mkwrite()
                                       ni->initialized_size =3D 32 KiB
  end < initialized_size (24 < 24)   <-- false using stale snapshot
  skips zeroing cluster 1

Because cluster 1 is never zeroed, [24 KiB, 28 KiB) remains unzeroed on
disk below ni->initialized_size, leaking stale disk data to unprivileged
readers.  ntfs_write_simple_iomap_begin_non_resident() has the same
stale-snapshot reuse across ntfs_zero_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085822.1713=
956-1-zenghongling@kylinos.cn?part=3D3
