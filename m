Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891868;
	b=bZ1TF/swptiNzo8dCn7rHPjHAnETYC1UsDkz77PsYXSiSJ9R2ucZ1Adn8Znus8tadiBp
	 KBBLmi2MBliiWGLpGg+Z79OvClIwYoiACrMzrLYKZikz86x1eM4RBwYE7V7HNNeru1UUx
	 1SehRjbNDM0ONy9s1S/VpE48z0+T9X86eDdeg8EYCKnu8YShqfXsn/g9w0IbQ3+gwkvvs
	 s9LtMhyFh0dAlw/HF0ewdocm0SmZMtgeUOfazV6Ygw/iYmX9P2KR0MYAUejki6fgRiCXF
	 CMgv8ynenDQeIFzo8qDTBNF+rQtTdgPKmVKjibsl20yMra5XV0iuy4arJhbuHA/uxYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iz1/yBhQSXbc+O/TsZdkn46YX22PIDjCwkksTziTmDg=;
	b=5YCmdMaSmHb56Q2YNarAjEjZ8czFXDnpbjOoDvnAy6ORV2XBp77KUokvfKaBnebvw1af
	 UnZx7Uv5lZsEneatzrUjoPC25BJz0Nf/2I6Hxb4EAvIv1TpKZyAHUArRS9IUtU5Z6Y4UI
	 u51yokG63iyDXpG1H9YIjSY1TwPyVqugvwRq577eI4NsqIFXNFyjqKc33BvjRApUwfZVU
	 OuVWWmP97nLjhYJMZbACLV58BfFt1lbLbP/aWax96ps7z8jWz2qh8Qnqyw0pA3YS9xlUT
	 JqrLl06b6hv7wvz8dMMgjt4lgiUB6nB2lOlEU+rVcCoOtRahKW5t1PzqXSDLYUQ0+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNWFELqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F70A606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 12:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNWFELqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0871F000CA;
	Sat,  2 Jan 2027 12:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891868;
	bh=Iz1/yBhQSXbc+O/TsZdkn46YX22PIDjCwkksTziTmDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNWFELqXK1yE5+tgaQCynrVOZdasmtuNjdv3mOv00uYGjdg2ayTiYWwLZ78P7v5bO
	 XG2qKwAHZJ+bGXd4/7Eex9HKCcjh42I48VdJkVeixwCoR2XbfImoD6D5EM1QLaCLbp
	 2RrV1UuQ0I351wBuTeOyU+btwoIdRtXRHiFrFeFupT7+1UpCZvXmmPNgieSkMAnvwu
	 Yhj6cdeLTsLzwnSiovRT1bPTH86FAG571ITZtrWhxOOtUK3RsmAEjK7IAECAVEjDrG
	 quHK+rUdsmXRaAJMCRYCvVouK/MRYQAQPi7YlKO/7acMAIaX6FN8kHGWPgwXt+Sarj
	 /MVAsAmLN/m4w==
Message-ID: <sashiko-outbox-295399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ntfs: write the mft record before the blocks of a
 split index
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102115019.3681656-3-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
 <20270102115019.3681656-3-rich.varone271@gmail.com>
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
Date: Sat, 02 Jan 2027 12:11:07 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] ntfs: refusing index writeback on MFT error breaks VFS freeze
  and syncfs()
- [Medium] ntfs: MFT-before-block ordering regresses fsync() crash
  consistency
- [Medium] ntfs: NVolSetErrors() in ntfs_index_writepages() bypasses
  error policies
- [Medium] ntfs: failed ntfs_write_split_records() leaves NI_Dirty clear
  for fsync()
- [Medium] ntfs: race in ntfs_index_writepages() swallows errors and
  advances splits
- [Medium] ntfs: lock order inversion between mft_ni->runlist.lock and
  extent_lock
- [Medium] ntfs: writeback convoy repeats MFT writes in
  ntfs_index_writepages()
- [Medium] ntfs: dir->mrec_lock held across I/O wait in
  ntfs_index_writepages()
- [Low] ntfs: 32-bit index_splits wraparound pins index_splits_done
--

commit 59d04e3bc5531347bde996942c361eaa6aab2a19
Author: Richard Varone <rich.varone271@gmail.com>

ntfs: write the mft record before the blocks of a split index

This commit tracks directory index block splits and orders index writeback
so that extent and base MFT records are written synchronously before dirty
$INDEX_ALLOCATION blocks. It also updates ntfs_inode_sync_filename() to
trigger full index writeback instead of syncing a single block when a split
is pending.

Link: https://lore.kernel.org/all/20270101230052.206241-1-rich.varone271@gm=
ail.com/

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index f8a3b993ab6df..727cfd2dcb786 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -252,6 +252,96 @@ static void ntfs_readahead(struct readahead_control =
*rac)
>  	iomap_readahead(ntfs_read_iomap_next, &ctx, NULL);
>  }
> =20
> +/*
> + * Write all mft records of @dir and wait, the base record last.  The in=
dex root
> + * can be in an extent record.  Then it can reach the disk before the ot=
hers.
> + */
> +static int ntfs_write_split_records(struct ntfs_inode *dir)
> +{
> +	struct ntfs_inode *ni, *mft_ni =3D NTFS_I(dir->vol->mft_ino);
> +	struct mft_record *m;
> +	int i, err;
> +
> +	down_read(&mft_ni->runlist.lock);
> +	mutex_lock(&dir->extent_lock);
> +	err =3D ntfs_get_block_mft_record(mft_ni, dir);
> +	for (i =3D 0; !err && i < dir->nr_extents; i++)
> +		err =3D ntfs_get_block_mft_record(mft_ni,
> +						dir->ext.extent_ntfs_inos[i]);
> +	up_read(&mft_ni->runlist.lock);
> +	/* The caller holds the mrec_lock of @dir, which covers its extents. */
> +	for (i =3D dir->nr_extents - 1; !err && i >=3D -1; i--) {
> +		ni =3D i < 0 ? dir : dir->ext.extent_ntfs_inos[i];
> +		m =3D map_mft_record(ni);

[Severity: Medium]
Can calling map_mft_record() while holding dir->extent_lock invert the lock
order with mft_ni->runlist.lock?

Just above, this function takes mft_ni->runlist.lock before dir->extent_loc=
k.
If an attached extent inode in dir->ext.extent_ntfs_inos[] has ni->folio =
=3D=3D
NULL (as left by ntfs_extent_inode_open() via ntfs_inode_attach_all_extents=
())
and its $MFT folio is not cached, map_mft_record() -> map_mft_record_folio()
-> ntfs_read_metadata_folio() -> ntfs_read_folio() ->
ntfs_read_iomap_begin_non_resident() takes mft_ni->runlist.lock for write
while dir->extent_lock is held, triggering a lockdep circular dependency
warning.

> +		err =3D PTR_ERR_OR_ZERO(m);
> +		if (err)
> +			break;
> +		/* An earlier write can have failed, which leaves it clean. */
> +		NInoSetDirty(ni);
> +		err =3D write_mft_record(ni, m, 1);
> +		unmap_mft_record(ni);

[Severity: Medium]
When write_mft_record() fails with a non-ENOMEM error such as -EIO, does
leaving NI_Dirty cleared cause a later fsync() on the directory to miss the
failed MFT record?

write_mft_record_nolock() clears NI_Dirty via NInoTestClearDirty(ni) before
I/O submission and does not restore it on non-ENOMEM failures. If background
writeback or ntfs_inode_sync_filename() (which ignores the return value of
filemap_fdatawrite()) hits this error, a subsequent ntfs_dir_fsync() on the
directory itself calls __ntfs_write_inode(), which skips any base or extent
record whose NI_Dirty bit is clear and returns 0.

> +	}
> +	mutex_unlock(&dir->extent_lock);
> +	return err;
> +}
> +
> +/*
> + * A split cuts an index block.  The way to the other half of its entrie=
s begins
> + * in the mft record and can go on through other index blocks.  So after=
 a split
> + * write the record, then all dirty blocks, or these entries can be lost=
.  If
> + * the record fails, the blocks must stay in memory.  mrec_lock keeps ne=
w splits
> + * out meanwhile.  Readers need it too, so drop it to wait for the block=
s.  A
> + * block that the disk refuses is lost, as in any page cache write.
> + */
> +static int ntfs_index_writepages(struct iomap_writepage_ctx *wpc)
> +{
> +	struct inode *vi =3D wpc->inode;
> +	struct writeback_control *wbc =3D wpc->wbc;
> +	struct ntfs_inode *dir =3D NTFS_I(vi)->ext.base_ntfs_ino;
> +	struct writeback_control all =3D {
> +		.sync_mode	=3D WB_SYNC_ALL,
> +		.nr_to_write	=3D LONG_MAX,
> +		.range_end	=3D LLONG_MAX,
> +	};
> +	unsigned long splits;
> +	errseq_t since =3D 0;
> +	int err;
> +
> +	mutex_lock_nested(&dir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
> +	splits =3D dir->index_splits;
> +	if (splits =3D=3D dir->index_splits_done) {
> +		err =3D iomap_writepages(wpc);
> +		goto unlock;
> +	}

[Severity: Medium]
Does holding dir->mrec_lock across iomap_writepages() stall directory
lookups and listings on disk I/O waits, even when no split is pending?

When wbc->sync_mode is WB_SYNC_ALL (on the split path, or during sync() and
fsync() on the non-split path), iomap_writepages() -> writeback_iter() ->
folio_prepare_writeback() sleeps in folio_wait_writeback() for any dirty
folio already under writeback while dir->mrec_lock is held. Concurrent
ntfs_lookup() and ntfs_readdir() callers then block on dir->mrec_lock for
the duration of the I/O. On the split path, replacing a background flusher's
bounded WB_SYNC_NONE wbc with unbounded WB_SYNC_ALL plus
filemap_fdatawait_keep_errors() also stalls writeback of other inodes on the
backing device.

> +	err =3D ntfs_write_split_records(dir);

[Severity: Medium]
Does writing the directory MFT records before dirty index blocks introduce a
crash-consistency regression for fsync()?

Previously ntfs_file_fsync() synced AT_INDEX_ALLOCATION blocks before the
parent directory's MFT record. When a split is pending, writing the MFT
record first exposes $INDEX_ROOT pointers to stale on-disk contents if
ntfs_ir_reparent() reused a free block inside $INDEX_ALLOCATION (which
ntfs_ib_write_new() leaves dirty in the page cache), or removes an existing
name from $INDEX_ROOT before its new block reaches disk after
ntfs_ih_takeout(). Power loss between the two writes can leave the directory
unreadable or lose that file name.

> +	if (err) {
> +		/* The blocks stay dirty, so a retry after -ENOMEM has them. */
> +		if (err !=3D -ENOMEM)
> +			NVolSetErrors(dir->vol);
> +		goto unlock;
> +	}

[Severity: Medium]
Can returning early while dirty pages remain on vi->i_mapping break
filesystem freeze and syncfs()?

Because iomap_writepages() is skipped and mapping_set_error() is not called,
vi stays on wb->b_dirty across sync_inodes_sb() (which discards
do_writepages() errors). Under the default errors=3Dcontinue mount option,
ntfs_sync_fs() and freeze_super_locked() can still return 0, after which
background flusher retries keep entering ntfs_write_split_records() and
issuing synchronous MFT writes to the frozen block device. Non-bio errors in
ntfs_write_split_records() also never record an error in sb->s_wb_err, so
syncfs() returns 0 despite unwritten index blocks.

> +	/* Mark older errors as seen: only errors of this pass count here. */
> +	errseq_check_and_advance(&vi->i_mapping->wb_err, &since);
> +	wbc_attach_fdatawrite_inode(&all, vi);
> +	wpc->wbc =3D &all;
> +	err =3D iomap_writepages(wpc);
> +	wbc_detach_inode(&all);
> +	wbc->nr_to_write -=3D LONG_MAX - all.nr_to_write;
> +	mutex_unlock(&dir->mrec_lock);
> +	/* Others can clear the error flags that this returns, so ignore them. =
*/
> +	filemap_fdatawait_keep_errors(vi->i_mapping);
> +	err =3D err ?: errseq_check_and_advance(&vi->i_mapping->wb_err, &since);

[Severity: Medium]
Can a concurrent ntfs_index_writepages() caller swallow an index-block -EIO
from an in-flight split writeback and falsely advance dir->index_splits_don=
e?

CPU0                                CPU1
ntfs_index_writepages()
  mutex_lock(&dir->mrec_lock)
  ntfs_write_split_records()
  errseq_check_and_advance()
  iomap_writepages() [submits F1]
                                    ntfs_index_writepages()
                                      mutex_lock(&dir->mrec_lock)
  mutex_unlock(&dir->mrec_lock)
  [F1 bio fails: wb_err =3D -EIO]
                                      ntfs_write_split_records()
                                      errseq_check_and_advance() [eats -EIO]
                                      iomap_writepages() [F1 clean, 0]
                                      mutex_unlock(&dir->mrec_lock)
                                      filemap_fdatawait_keep_errors()
                                      errseq_check_and_advance() [returns 0]
                                      mutex_lock(&dir->mrec_lock)
                                      index_splits_done =3D splits <-- lost=
 err

Dropping dir->mrec_lock before waiting lets CPU1 enter for the same split
after F1's bio fails. CPU1's first errseq_check_and_advance() treats that
-EIO as an older error and discards it, iomap_writepages() sees F1 clean and
returns 0, and CPU1 advances dir->index_splits_done even though the split
blocks failed to reach disk.

> +	mutex_lock_nested(&dir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
> +	/* A split that came in meanwhile is not covered. */
> +	if (!err)
> +		dir->index_splits_done =3D max(dir->index_splits_done, splits);

[Severity: Medium]
Does leaving dir->index_splits_done behind while dir->mrec_lock is dropped
create a writeback convoy of redundant synchronous MFT writes?

While the first caller sleeps in filemap_fdatawait_keep_errors(), concurrent
callers (such as parallel fsync() calls on files in the same directory)
acquire the FIFO dir->mrec_lock ahead of it, still see splits !=3D
dir->index_splits_done, and each unconditionally re-dirties and synchronous=
ly
rewrites all extent and base MFT records in ntfs_write_split_records().
Tracking an in-progress split flush would avoid repeating those MFT writes.

> +	else
> +		NVolSetErrors(dir->vol);

[Severity: Medium]
Should this call ntfs_error() instead of NVolSetErrors(dir->vol) (here and
on the ntfs_write_split_records() error path above)?

NVolSetErrors() only sets NV_Errors in vol->flags without invoking
ntfs_handle_error(), and index-block writeback uses generic
iomap_ioend_writeback_submit with no NTFS end_io callback. As a result,
split index-block writeback errors and pre-bio MFT write failures bypass
errors=3Dremount-ro, errors=3Dpanic, and -ENODEV shutdown.

[ ... ]

> diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
> index 58083ddf3ea1b..2b28d00bab44f 100644
> --- a/fs/ntfs/inode.h
> +++ b/fs/ntfs/inode.h
> @@ -151,6 +154,8 @@ struct ntfs_inode {
>  	loff_t cb_zeroed_from;
>  	char *target;
>  	u32 linuxflags;
> +	unsigned long index_splits;
> +	unsigned long index_splits_done;
>  };

[Severity: Low]
Can index_splits wrap around on 32-bit kernels and pin index_splits_done
near ULONG_MAX?

Once index_splits wraps to 0 after 2^32 splits, dir->index_splits_done =3D
max(dir->index_splits_done, splits) in ntfs_index_writepages() keeps
index_splits_done latched at ULONG_MAX, forcing every subsequent index
writeback and ntfs_inode_sync_filename() onto the full synchronous split
path. Using u64 counters would avoid the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102115019.3681=
656-1-rich.varone271@gmail.com?part=3D2
