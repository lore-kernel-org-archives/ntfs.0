Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704306;
	b=v2ZpBPl5o1uSVhwb7omhZomZwzjTr5cVwxKUImwCpC6cTWNLwuaImI7fGkOD74Ft91Q5
	 wu88em/xO+/OCcgMEkjzfqjMUbIw31leAvtlsKV6ghOlS6R+QiSFm8QMaC89VI1v+oBCH
	 qVW7Mb2NZTAJFXUXd7amDsdXkPsIIAff8puBfkWEHO6zRTCh/K2I7j1u+IGhe0LJMFJok
	 wEZAyoa9xGRKQ20T/FkK2GcvbeTM5cpAPzuTWfQipSpljV3fBp2lRV1anjFnZ9gRbzi7c
	 TSyW0oSyIGYF6MwtdGJs2221g1+uJ2bAV5XK7MjpPIjX8G0wjxfDznoUcooK9Vb5nRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cJug4QtJiYiWJGFKdKP1qfy5H5gdWdNYTRQXy8Rvr8A=;
	b=RtCBn0Qd5OgTyMRL0EbB2twglF3Dd3lsLBpOM9vMh2Shmc4k4sMd8TILfrgjW/NnomAJ
	 d0193AbuEJl5uGz+PaeSTxmknxx2Gbg+7kon/cedZCQIJmq8zy0pWNpjZvhaUJdZ51WsI
	 ohfy+taHv5hE7J+8Sl6o8Rjon92Cl8bNppv5kMnDTXBC8rK0scaaX94OuuMaZevgwMtgt
	 /l2swLoCkFL3HVl4oOI4iZ8g/z0wRlIzoJhBLZlbjz8tKrEmzFUNh7TW2EP/5vICGNMl6
	 /nmNWqYI3ZKwsHiZeZ5bsnQLo2fuh8WO4gpqUatKyt0T8TgbUR6j17z8v+O6WZiECbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/ogOBN5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5269C606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/ogOBN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1819B1F0092B;
	Tue,  8 Dec 2026 04:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704306;
	bh=cJug4QtJiYiWJGFKdKP1qfy5H5gdWdNYTRQXy8Rvr8A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/ogOBN5pxDhZ+y4jvBSqEtWhkpAHj1zPV+tkKo+4FH7XO8dVEhaW8CcZ53QEYB0k
	 wlaVvjB9/uD+XY5EjI++A0ZJC8sViCjrUFBRuVDah9J13HtwAY9kihRNFQKHkc159A
	 BXNzVbKoVaqvjBRyhZCaWfCmnfRQRKoHTosnl0Z7+8tzSnkRdgebvSORYIKMlLqqHp
	 wlGjEN3UFDN5Ek+TT9EX9MRhpVXYwa9wEuxUqG8o9eFBNMj5D1Qb1WPxQKdb13Z0k4
	 drrQMYlOLJi/Gx96GqAzSl2UbfXE6IFBq0+vj4AlsaVrZnJK4zkrF3RQyIMJIwijtj
	 5LRLI4TThgbWA==
Message-ID: <sashiko-outbox-255744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/16] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-8-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-8-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 04:31:45 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: quadratic runlist scan and realloc in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: unconditional full-file runlist mapping in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: GFP_FS metadata folio alloc under locks in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: unconditional IOMAP_F_NEW defeats guard in
  ntfs_write_iomap_end()
--

commit 482e355907821c79056db2fe03ca99696d09faf5
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit adds ntfs_attr_punch_delalloc() and calls it from
ntfs_write_iomap_end(), the ->iomap_begin() error path, and
ntfs_write_rollback() to turn unused delalloc clusters back into holes and
release their reservations after a failed or short buffered write.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index b998aa3906c29..9d719538e2f21 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4469,6 +4469,69 @@ void ntfs_release_delalloc_evicted(struct ntfs_ino=
de *ni)
[ ... ]
> +void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 =
len)
> +{
> +	struct runlist_element *rl, *punch_rl;
> +	s64 vcn =3D start_vcn, end_vcn =3D start_vcn + len, run_end;
> +	size_t new_rl_count;
> +	int rl_count, err;
> +
> +	lockdep_assert_held_write(&ni->runlist.lock);
> +
> +	err =3D ntfs_attr_map_whole_runlist(ni);

[Severity: Medium]
Can ntfs_attr_map_whole_runlist() here enter fs_reclaim while holding
invalidate_lock, folio_lock(), mrec_lock, and runlist.lock?

When an inode opened from disk does not have NInoFullyMapped(ni) set,
ntfs_attr_map_whole_runlist() maps MFT records via ntfs_read_metadata_folio=
(),
which calls __filemap_get_folio() with mapping_gfp_mask(mapping) (including
__GFP_FS, without FGP_NOFS).  Neither ntfs_write_delalloc_punch() nor
ntfs_write_punch_past_eof() wraps this in memalloc_nofs_save(), while
reclaim-driven inode eviction acquires mrec_lock and runlist.lock:

CPU0                              CPU1
----                              ----
lock(&mrec_ni->mrec_lock)
lock(&ni->runlist.lock)
                                  fs_reclaim_acquire()
                                  lock(&ni->mrec_lock)
fs_reclaim_acquire()

 *** DEADLOCK ***

CPU0: ntfs_write_delalloc_punch() -> ntfs_attr_punch_delalloc() ->
      ntfs_attr_map_whole_runlist() -> ntfs_read_metadata_folio()
CPU1: ntfs_evict_big_inode() -> ntfs_commit_inode() ->
      __ntfs_write_inode()

On a failed or short buffered write under memory pressure, this creates a
circular locking dependency with fs_reclaim and triggers lockdep splats.

> +	if (err) {
> +		ntfs_error(ni->vol->sb,
> +			   "Failed to map the runlist to drop delalloc runs: %d", err);
> +		return;
> +	}

[Severity: Medium]
Does this need to map the entire file's runlist just to punch already-mapped
LCN_DELALLOC runs?

ntfs_write_simple_iomap_begin_non_resident() only maps the target VCN lazily
and never sets NInoFullyMapped(ni), so on a fragmented multi-extent file the
first short or IOCB_NOWAIT -EAGAIN buffered write forces synchronous MFT
reads for every extent in the file while holding i_rwsem, invalidate_lock,
folio_lock(), mrec_lock, and runlist.lock.  If mapping an unrelated distant
extent fails with -ENOMEM or -EIO, this early return also skips punching the
already-in-memory LCN_DELALLOC runs and leaks their cluster reservations
until inode eviction.

Updating the already-mapped LCN_DELALLOC runs in memory directly avoids both
the full-file MFT I/O and the reservation leak.

> +
> +	while (vcn < end_vcn) {
> +		rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +		if (!rl || !rl->length)
> +			break;
> +		run_end =3D min(rl->vcn + rl->length, end_vcn);
> +		if (rl->lcn !=3D LCN_DELALLOC) {
> +			vcn =3D run_end;
> +			continue;
> +		}
> +
> +		for (rl =3D ni->runlist.rl, rl_count =3D 0; rl->length; rl++)
> +			rl_count++;
> +		rl =3D ntfs_rl_punch_hole(ni->runlist.rl, rl_count + 1, vcn,
> +					run_end - vcn, &punch_rl, &new_rl_count);
> +		if (IS_ERR(rl)) {
> +			ntfs_error(ni->vol->sb,
> +				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
> +				   vcn, PTR_ERR(rl));
> +			break;
> +		}
> +		kvfree(punch_rl);

[Severity: Medium]
Won't this loop become quadratic on fragmented files?

ntfs_rl_find_vcn_nolock() scans linearly from ni->runlist.rl[0] on every
iteration, including when skipping non-delalloc runs, so scanning M runs
does O(M * R) work even when no delalloc runs exist (for example, during
ntfs_write_punch_past_eof() over a fragmented FALLOC_FL_KEEP_SIZE range).
For each LCN_DELALLOC run, the loop also re-walks the whole runlist to count
elements, then ntfs_rl_punch_hole() does two more linear scans, allocates a
punch_rl that is immediately freed, and reallocates and copies the entire
runlist array.  Across K clean gaps passed by iomap_write_delalloc_release(=
),
this produces O(K * R + K^2) work while holding i_rwsem, invalidate_lock,
folio_lock(), mrec_lock, and runlist.lock.

Advancing through the runlist in place instead of restarting from element 0
and calling ntfs_rl_punch_hole() on every run would avoid the quadratic
rescans and repeated full-array reallocations.

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 8124c5f627008..dbf1ee9e4a9dd 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
[ ... ]
> @@ -774,6 +839,10 @@ static int ntfs_write_iomap_end(struct inode *inode,=
 loff_t pos, loff_t length,
>  	if (iomap->type =3D=3D IOMAP_INLINE)
>  		return ntfs_write_iomap_end_resident(inode, pos, length,
>  						     written, flags, iomap);
> +	if (iomap->type =3D=3D IOMAP_DELALLOC && iomap->flags & IOMAP_F_NEW &&
> +	    !(flags & IOMAP_FAULT) && written < length)
> +		ntfs_write_delalloc_release(inode, pos, length, written, flags,
> +					    iomap);
>  	return written;
>  }

[Severity: Medium]
Is the IOMAP_F_NEW check here effective for pre-existing delalloc extents?

ntfs_write_simple_iomap_begin_non_resident() sets IOMAP_F_NEW outside the
hole check:

fs/ntfs/iomap.c:ntfs_write_simple_iomap_begin_non_resident() {
	...
		iomap->flags =3D IOMAP_F_NEW;
		if (lcn <=3D LCN_HOLE) {
	...
}

Because pre-existing LCN_DELALLOC runs also get IOMAP_F_NEW, overwrites that
reserved no clusters still enter ntfs_write_delalloc_release() when
written < length.  Since ntfs_file_open() sets FMODE_NOWAIT, a pwritev2()
with RWF_NOWAIT that bails out with -EAGAIN on a locked folio will then
block in ntfs_write_delalloc_release() on exclusive filemap_invalidate_lock=
()
and filemap_lock_folio() across the uncopied range.

Moving iomap->flags =3D IOMAP_F_NEW inside if (lcn <=3D LCN_HOLE) makes this
guard work while preserving zeroing in iomap_block_needs_zeroing(), which
already returns true whenever srcmap->type !=3D IOMAP_MAPPED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D8
