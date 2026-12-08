Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758407;
	b=sIZSpEBXbsw+kGXeYeqnB6iXD4MWQ8lfc8NibYqjF6zobyBokBR4teEF3+HYTkSZTMZa
	 5ADh9FOQiGm5Ykbvr8pyvvgAVmIbD7vgkVw5cZpE2mNRTgo3G0xOCFStrSX+g1BrY0Znx
	 S/tNe0yXI7k5LH6GDvZ/OrT1PpclhwmdFSOVNW3g42LLcHFSXixngnUd051NcGYqWvRjF
	 TTejCKBzAzdDxGaC0BbXXqen92YTqzJW3vu/aDNhB3Dfr5e4OAKss3c25w59ANEl1qJsf
	 y3zFae20yrq2RqAYAzg0gqOJ/1gDb6dsTyDQVfdvY7C8xWCp+6SIp9Bo+OsoezYF7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iQmoijWIev1vp7SYKCP756Iv+Vq4uFw0i1v78Lv4oFo=;
	b=qimHcoa+XNe+NJohurGtbIzB/Rh7CJ051KH8FqWPr8aXAINOH0m5qRuB9rMzEH/Y/fSu
	 44u2dG+EP4jB54Gr5UwA3FHFp1xskmpl5ZeZXss6vXnG5XguGMoJNU43JhVds6mQ17dcT
	 NwG8tVMxSG3EgVNbpekihlyfZDJPIX6sXHbAD5/g1H5hnuKw9btED1BtKV718awXpvLRA
	 wgMdG91OQHel+xdvO+U3AdV9btQ3mRU80Kgseg4o8EDOIUsUQYHIYMoQVCAQGF32SnKxF
	 szQBbkj6yEJuHoVQ7qvRiU+dU9ROjQc04Dx+s43fbNuxsmrr8qUrC0WN9VS2xIojtew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpzW9wiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986FE606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpzW9wiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313CA1F00A04;
	Tue,  8 Dec 2026 19:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758407;
	bh=iQmoijWIev1vp7SYKCP756Iv+Vq4uFw0i1v78Lv4oFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QpzW9wiWxYtajUmhz7+9fUwn/bV1h9TcFSziNLC1qpXatens1bbwV8Ob8btQ+JXHP
	 4AxUCDxECBEdti32T29wC9jxjnE2hSduxwvEVePB5FEYvyLcVaS5qCGDKGaFwhR5DX
	 5FW9ioOUsGG8uO80CxrP+ZVPEmn8B+0ust+X/jMoIXpMOss41QmIl46cn2Wk63gZwx
	 oKjz9gBhlJ4acGa5u18ptaderZtxVvgGAi6bUCnf/yixxoU0lnS3CQZ7khmu2ZKRfU
	 fUUxDerYSLUlrPEPYBkxQeZp89mtOnC1s5WeT03pfNflV18NHi2KWkxftATTqj3r7o
	 WIGwrFoSeZERA==
Message-ID: <sashiko-outbox-257337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/17] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-8-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-8-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:33:26 +0000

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

commit 142db1cc41785cc3850bcb76dcf70d6bd0a6d083
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit punches out unused LCN_DELALLOC runs and releases their
cluster reservations when a buffered write fails or comes up short, using
iomap_write_delalloc_release() in ->iomap_end() and a new
ntfs_attr_punch_delalloc() helper in the error and rollback paths.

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
> +	if (err) {
> +		ntfs_error(ni->vol->sb,
> +			   "Failed to map the runlist to drop delalloc runs: %d", err);
> +		return;
> +	}

[Severity: Medium]
Does ntfs_attr_punch_delalloc() need to call ntfs_attr_map_whole_runlist()
unconditionally?

On a multi-extent file with a lazily mapped runlist, a short buffered
write or ntfs_write_rollback() forces synchronous reads of every unmapped
extent MFT record under i_rwsem, invalidate_lock, folio_lock(), mrec_lock,
and write-locked runlist.lock, even when ni->i_dealloc_clusters is zero.

If mapping an unrelated distant extent fails with -ENOMEM or -EIO, this
also aborts before punching already-mapped LCN_DELALLOC runs, leaking
their reservations until eviction.  Updating in-memory LCN_DELALLOC runs
without mapping the whole runlist avoids both the disk I/O and the leak.

[Severity: Medium]
Can ntfs_attr_map_whole_runlist() recurse into fs_reclaim while holding
mrec_lock and runlist.lock?

When NInoFullyMapped(ni) is clear and an MFT folio is uncached,
ntfs_read_metadata_folio() calls __filemap_get_folio() with __GFP_FS set
and no memalloc_nofs_save().  Reclaim-reachable eviction of a dirty inode
acquires mrec_lock and runlist.lock:

CPU0                              CPU1
----                              ----
lock(&mrec_ni->mrec_lock)
lock(&ni->runlist.lock)
                                  lock(fs_reclaim)
                                  lock(&ni->mrec_lock)
lock(fs_reclaim)

 *** DEADLOCK ***

CPU0: ntfs_write_delalloc_punch() -> ntfs_attr_punch_delalloc() ->
      ntfs_attr_map_whole_runlist() -> ntfs_read_metadata_folio()
CPU1: ntfs_evict_big_inode() -> ntfs_commit_inode() ->
      __ntfs_write_inode()

On a failed or short buffered write under memory pressure, this triggers a
lockdep circular-locking splat and risks reclaim deadlock under
invalidate_lock, folio_lock(), mrec_lock, and runlist.lock.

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
> +		ni->runlist.rl =3D rl;
> +		ni->runlist.count =3D new_rl_count;
> +
> +		ntfs_release_dirty_clusters(ni->vol, run_end - vcn);
> +		ni->i_dealloc_clusters -=3D min_t(s64, run_end - vcn,
> +						ni->i_dealloc_clusters);
> +		vcn =3D run_end;
> +	}

[Severity: Medium]
Can this loop become quadratic on a fragmented file?

Each iteration restarts a linear scan from ni->runlist.rl[0] via
ntfs_rl_find_vcn_nolock(), even when skipping non-delalloc runs.  On a
rollback over a fragmented FALLOC_FL_KEEP_SIZE preallocation, that does
O(M * R) work even when no delalloc runs exist in the range.

For every LCN_DELALLOC run, this also recounts the full runlist from index
0 instead of using ni->runlist.count, then calls ntfs_rl_punch_hole(),
which does two more linear scans, allocates a discarded punch_rl, and
reallocates and copies the whole runlist array.

Because iomap_write_delalloc_release() invokes ntfs_write_delalloc_punch()
once per clean gap between dirty folios, this multiplies the full-runlist
scans and reallocations while holding exclusive i_rwsem, invalidate_lock,
folio_lock(), mrec_lock, and write-locked runlist.lock.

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
Is the IOMAP_F_NEW guard effective here for pre-existing delalloc runs?

ntfs_write_simple_iomap_begin_non_resident() sets iomap->flags =3D
IOMAP_F_NEW outside if (lcn <=3D LCN_HOLE), so overwrites of pre-existing
LCN_DELALLOC runs always have IOMAP_F_NEW set as well.

Because ntfs_file_open() sets FMODE_NOWAIT, a pwritev2(..., RWF_NOWAIT)
buffered overwrite that hits -EAGAIN in iomap_get_folio() (FGP_NOWAIT)
falls into ntfs_write_delalloc_release() and blocks on exclusive
filemap_invalidate_lock() and filemap_lock_folio() over the uncopied range.

Moving iomap->flags =3D IOMAP_F_NEW inside if (lcn <=3D LCN_HOLE) makes the
guard effective while keeping zeroing intact, since
iomap_block_needs_zeroing() already treats IOMAP_DELALLOC as needing
zeroing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D8
