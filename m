Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295524;
	b=Ot0bu8DyZ2fcufSlELipu0btcfQ5ZBWWN01hOUFkz49YL7lC9QVJhLpvMW/E2p2DukFZ
	 2F8bK0KyVuPHhSpTPiC+t4bf3jUjVRCuZPTTyE1+xJIcwYGnxr7iW8/7CKPsrNOa1HlWT
	 5WiJiWr2ex/MfwO+Gpj4lIoTb+jaMFeM2yY4TD3PozamVnb72cJ5TnKL2c1FO+rMVoYF7
	 rnQ43B0EvKbMv0JNRE16cPJvG+zCli/9CC9D3vKN1ATBXUf8fkdxOfo/z/bVCehwbjQV+
	 zgl+eDpEwDzZNOp/qF1e6ubGhYTg7U1mrk2b8wqmONEh70eqhYYvE75RHi+HZrIJhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sDAgemV6HL446aoP9Uao8EzP3d92a4xX63qt9RTeLAw=;
	b=2IytVy7sf+SHyX0j0xQ01YIvCC1j5Rvpo7TUDLDnNhq57Vrv6T/+dJViMRGoClnawgOG
	 j4pDNSIqO/vH/CnSFgIvoz3WZlW6mEWuTXvoJUOOq8FoiUATB+tkIyp9ylQ52brM6PZxg
	 Nw5XeA4STnJhMAJCBMPLUV0qPMOmpwalLW8b8KwfxN7OrBYFDwVzirV2d7VHLjZWZ5db2
	 uQOdv2T2xaOaRhJgweAchSskmYIuku6tHvoHFs4b0+Tmur8W2AQBnwC8qECW1POPvT4Rz
	 4qVq+EHNo4EQA4aP4yU9I1a9HBH/g5N2NnB92gB1/Z5W1DfTQD8Hl5ZDecJb4kO9CTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsW3oNSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF25606A68B
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 00:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsW3oNSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921411F01565;
	Tue, 15 Dec 2026 00:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295524;
	bh=sDAgemV6HL446aoP9Uao8EzP3d92a4xX63qt9RTeLAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HsW3oNSaDFonkQ9QnRu04r0KXOTxz51YhP2cimlCRkWDpNA/LjioMfzenrWDUtYVE
	 kP29o1lqKL6blC4cQEOfKVmKao75K9LYR+6V4oqY4/OSruEnfmaB7R+4JlWqfutbON
	 HLCKIJevpZE1GsPRwqOJg+1WNh0XHrU2WWKP2UIG9u4Q5S5Gv0db9CgDA9b/34DjIi
	 8yMC6Y8Mf7E5JSeX/U3HfQMRar+fKfBE8QbtE3K22OXZOEaiLObeI2beFNTAL2sYCN
	 a+uMAEGwHIi29VV+bPbzEsH7WaXkVgAc9LqtmX8D4P67KV30mDB2E52b8rWDo7CiV8
	 j/E4yIViWXJEA==
Message-ID: <sashiko-outbox-269721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: discard the clusters of deleted files and punched
 holes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215003242.89205-1-evanfengff@gmail.com>
References: <20261215003242.89205-1-evanfengff@gmail.com>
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
Date: Tue, 15 Dec 2026 00:45:24 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ntfs: immediate discard wipes live attribute list metadata
  before MFT sync
- [High] ntfs: ntfs_cluster_free_from_rl_nolock() discards blocks after
  shutdown
- [Medium] ntfs: ntfs_discard_clusters() ignores blkdev_issue_discard()
  errors
- [Medium] ntfs: ntfs_discard_clusters() mishandles discard granularity
  and alignment
- [Medium] ntfs: ntfs_cluster_free_from_rl_nolock() discards blocks on
  SB_RDONLY mounts
- [Medium] ntfs: ntfs_cluster_free_from_rl_nolock() discards unwritten
  rollback runs
- [Medium] ntfs: unbatched per-run discards under lcnbmp_lock in cluster
  free
--

commit 98d9624313e244ac309b4ef193225136d6cd3c32
Author: Yifan Feng <evanfengff@gmail.com>

ntfs: discard the clusters of deleted files and punched holes

This commit adds ntfs_discard_clusters() and calls it from
ntfs_cluster_free_from_rl_nolock() when the discard mount option is set,
so clusters freed via runlists are discarded after their bitmap bits are
cleared.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 7e00016f42ade..d1e8a3569f7a4 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c
> @@ -19,6 +19,18 @@
>  #include "bitmap.h"
>  #include "ntfs.h"
> =20
> +static void ntfs_discard_clusters(struct ntfs_volume *vol, s64 lcn, s64 =
count)
> +{
> +	u32 gran =3D bdev_discard_granularity(vol->sb->s_bdev);
> +	sector_t start =3D ALIGN(NTFS_CLU_TO_B(vol, lcn), gran) >> SECTOR_SHIFT;
> +	sector_t end =3D ALIGN_DOWN(NTFS_CLU_TO_B(vol, lcn + count), gran) >>
> +		       SECTOR_SHIFT;

[Severity: Medium]
Can ALIGN() and ALIGN_DOWN() miscompute start and end when
bdev_discard_granularity() is not a power of two?

Block drivers such as dm-thin and SCSI sd can expose non-power-of-two
discard granularities (for example 192 KiB), where the bitmask rounding
turns an aligned extent like [0x30000, 0x60000) into start > end and
silently skips the discard.

This also ignores bdev_discard_alignment(), so on a partition that does
not start on a granularity boundary, freed extents can be clipped across
hardware discard units and never reclaimed.  Passing the freed range
directly to blkdev_issue_discard(), or using division-based rounding with
bdev_discard_alignment(), avoids both problems.

> +
> +	if (start < end)
> +		blkdev_issue_discard(vol->sb->s_bdev, start, end - start,
> +				     GFP_NOFS);
> +}

[Severity: Medium]
Should ntfs_discard_clusters() return the error from
blkdev_issue_discard() so the caller can stop discarding on failure?

blkdev_issue_discard() already turns -EOPNOTSUPP into 0, so a non-zero
return indicates a real error such as -EIO or -ENODEV.  If a device
fails while $Bitmap folios are cached, ntfs_cluster_free_from_rl_nolock()
will keep submitting synchronous failing discards for every remaining run
under vol->lcnbmp_lock, whereas __ntfs_cluster_free() bails out of
discarding on the first error.

This helper also duplicates the alignment and discard logic in
__ntfs_cluster_free(); sharing a single helper would avoid the
duplication.

[ ... ]

> @@ -57,6 +69,8 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume=
 *vol,
>  			nr_freed +=3D rl->length;
>  		else if (!ret || ret =3D=3D -ENOMEM)
>  			ret =3D err;
> +		if (!err && NVolDiscard(vol))
> +			ntfs_discard_clusters(vol, rl->lcn, rl->length);

[Severity: High]
Can discarding unconditionally in ntfs_cluster_free_from_rl_nolock() wipe
live attribute list metadata before the MFT update hits disk?

ntfs_attrlist_repack() updates $MFT record 0's mapping pairs in memory
and immediately calls ntfs_cluster_free_from_rl(vol, old_rl) without
flushing $MFT first.  With synchronous discard, a crash before $MFT
writeback leaves $MFT's $ATTRIBUTE_LIST pointing to destroyed clusters.

ntfs_attr_record_rm() also frees a non-resident $ATTRIBUTE_LIST via
ntfs_cluster_free_from_rl() before removing the attribute record from the
MFT record and ignores removal failure, which can leave even the in-memory
MFT record referencing already-discarded clusters.

[Severity: High]
Will this still discard blocks on disk after NVolShutdown(vol) is set?

After a filesystem shutdown, MFT and $Bitmap writeback are blocked by
NVolShutdown(vol), but evicting an open unlinked inode in
ntfs_evict_big_inode() (or calling ntfs_fallocate() to punch or collapse
a range when VOLUME_IS_DIRTY is already set) still reaches
ntfs_cluster_free_from_rl_nolock().  If the $Bitmap folios are cached,
ntfs_bitmap_clear_run() returns 0 and blkdev_issue_discard() wipes the
on-disk clusters while on-disk metadata still references them.

[Severity: Medium]
Should this also check !sb_rdonly(vol->sb) before issuing discards?

If a volume mounted with discard is remounted read-only on error
(ntfs_handle_error() with ON_ERRORS_REMOUNT_RO) or via a forced read-only
remount while an unlinked file is still open, evicting that inode calls
ntfs_evict_big_inode() -> ntfs_delete_base_inode() ->
ntfs_cluster_free_from_rl().  Because ntfs_bitmap_clear_run() succeeds on
cached folios, blkdev_issue_discard() sends destructive discards to the
block device on a read-only superblock while metadata writeback is
skipped.

[Severity: Medium]
Should rollback and retry callers be able to skip discards here, as
__ntfs_cluster_free() does with is_rollback?

ntfs_cluster_alloc() calls ntfs_cluster_free_from_rl_nolock() to roll
back tentative, unwritten runs under vol->lcnbmp_lock (for example when
MFT_ZONE fills up or concurrent allocations race past the unlocked
vol->free_clusters check), and ntfs_attr_extend_allocation() frees
unwritten clusters when retrying contiguous allocations.  Synchronously
discarding those runs adds unnecessary flash wear and holds
vol->lcnbmp_lock across failed allocations.

[Severity: Medium]
Is calling blkdev_issue_discard() once per run inside the loop going to
stall the volume on fragmented files?

Each blkdev_issue_discard() call blocks in submit_bio_wait() for a single
extent while vol->lcnbmp_lock is held for writing.  Because every cluster
allocation, truncation, unlink, and unrelated file or directory fsync()
takes vol->lcnbmp_lock exclusively, freeing a fragmented file with
hundreds or thousands of runs forces N serialized discard round trips
before any other thread can make progress.  Chaining the discard bios
across the runlist with __blkdev_issue_discard() under one plug and
waiting once with submit_bio_wait() would let the block layer merge and
queue them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215003242.8920=
5-1-evanfengff@gmail.com?part=3D1
