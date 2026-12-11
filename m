Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028246;
	b=as8qCvyXbYdbS5NXKVhtb0h0crM7pFucoMDiMpQUCKAfm6z+wQxXg2/4Tw35jmVZgR0f
	 dzT3wHQAhfPaihspefip3KCDTz6zq5VoC2bDDb5+UDATkNB/3qsO+6xR6HBJlR0luzhDq
	 JU4+F/NY10ZWnXcjLHeTGpg/ZNTpvxiByM5ZY/byT0rsHYMnWZFa4XZqGfYEQ5d//avZZ
	 RaUEJQhjEq765pEcqaS+TZculInaAxs0Sa55j/LHkcnJkXCq+CU5chTF3jF9pIbYchmMQ
	 MbmnGzHIUvjVj6P2al2GF3KXufFIGF61wbQSdWei6z47v2RKNv4T5KfRhyXvFbCblCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y/vxj20GvPwypJ3fvDH/HiFbwSmR4ucM7nzn+2b3yJU=;
	b=SDMSNaVWzbbMpgVL+iSaJG5INnywBUjytJkXKLZUhPQ27UPa2Kk0Cr5JK9K94uh9EN5i
	 97Ff9W8fRUrx99Snv3n4zciL1QpawkwyCgD8q0kFN7YaYP/9oqZUTx1pYGOBN4LWEGYa/
	 B1JrUKqJOqYnWuy7HEB12L9WGldesN60xmTz6Zah+S3oQEl5s28bu052mrAwT3rEPFT/F
	 3oVFdROwPiTykov8boMAr026epTbo9DiBz/yDCHvdAqEeVELGfnWLVeTWYAPkZestJWz3
	 GQhlN42qE5QbjdSl9QskAk15/s6ix7/bz3yyOU5QTSPpOEVpBmwcwEDNooAZ5xmHH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvi5LhpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C839606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kvi5LhpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9392F1F01566;
	Fri, 11 Dec 2026 22:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028245;
	bh=Y/vxj20GvPwypJ3fvDH/HiFbwSmR4ucM7nzn+2b3yJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kvi5LhpPmp+u2I0JpCMcnsrvDbJPoUaLIY7RRqQHxWhZLgwLUjjEbdoUYWE9hgEg+
	 qHCexKsNJrptJajaAX9CPg9JUckBGtmvCjWWQTIFZsAuPqS1Oaiw3J+vcTKSQgz6o4
	 rTsMZuHASIYnKsz/Dzarthls8Q4ryHysYGf1lvftL1WIA9WozP6SE4QvV1N2vbAs09
	 hgHT0JS0WtH8hbckyQwIQieRdsTPAa/Vy+VTAj7aygW/STOzU4ggSZuFHSigYE9yBT
	 psql4F5PjL9grHzdcZZlnT45D2svm9QbwmIdNP+dpfcXQq43tVRhAhZZGzhDvnsVSB
	 KHYrz6PV7m1hw==
Message-ID: <sashiko-outbox-264679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 08/18] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-8-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-8-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:30:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unconditional ntfs_attr_map_whole_runlist() in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: quadratic runlist reallocation and linear scans in
  ntfs_attr_punch_delalloc()
--

commit ce4b26557ffea78598a429977a5df9378efe984c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit adds ntfs_attr_punch_delalloc() and hooks it into the buffered
write ->iomap_end(), ->iomap_begin() error path, and ntfs_write_rollback()
to turn unused LCN_DELALLOC runs back into holes and release their cluster
reservations.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 3f42d1cb788fa..6afce8bea8abf 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4502,6 +4502,71 @@ void ntfs_release_delalloc_evicted(struct ntfs_ino=
de *ni)

[ ... ]

> +void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 =
len)
> +{
> +	struct runlist_element *rl, *new_rl, *punch_rl;
> +	s64 vcn =3D start_vcn, end_vcn =3D start_vcn + len, run_end;
> +	size_t new_rl_count;
> +	int err;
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
Does ntfs_attr_punch_delalloc() need to call ntfs_attr_map_whole_runlist()?

LCN_DELALLOC runs only exist in already-mapped runlist fragments, while
ntfs_write_simple_iomap_begin_non_resident() maps only the write's extent.
On a multi-extent file, a short buffered write (such as IOCB_NOWAIT
-EAGAIN) or a rollback with zero delalloc clusters reads every MFT extent.

That disk I/O runs while holding i_rwsem, invalidate_lock, folio_lock(),
mrec_lock, and runlist.lock, stalling concurrent readers, page faults, and
writeback.  If mapping an unrelated extent fails, this also returns early
and leaks the already-mapped delalloc reservations until inode eviction.

Checking ni->i_dealloc_clusters first and punching mapped LCN_DELALLOC runs
in memory avoids both issues and removes the dependency on
ntfs_rl_punch_hole()'s LCN_ENOENT terminator check.

> +
> +	rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +	while (vcn < end_vcn && rl && rl->length) {
> +		run_end =3D min(rl->vcn + rl->length, end_vcn);
> +		if (rl->lcn !=3D LCN_DELALLOC) {
> +			/* runs are contiguous: the next one starts at run_end */
> +			vcn =3D run_end;
> +			rl++;
> +			continue;
> +		}
> +
> +		new_rl =3D ntfs_rl_punch_hole(ni->runlist.rl,
> +					    (int)ni->runlist.count, vcn,
> +					    run_end - vcn, &punch_rl,
> +					    &new_rl_count);
> +		if (IS_ERR(new_rl)) {
> +			ntfs_error(ni->vol->sb,
> +				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
> +				   vcn, PTR_ERR(new_rl));
> +			break;
> +		}
> +		kvfree(punch_rl);
> +		ni->runlist.rl =3D new_rl;
> +		ni->runlist.count =3D new_rl_count;
> +
> +		ntfs_release_dirty_clusters(ni->vol, run_end - vcn);
> +		ni->i_dealloc_clusters -=3D min_t(s64, run_end - vcn,
> +						ni->i_dealloc_clusters);
> +		vcn =3D run_end;
> +		/* the punch gave the runlist a new array */
> +		rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +	}
> +}

[Severity: Medium]
Can this loop go quadratic on a fragmented file?

For every LCN_DELALLOC run, ntfs_rl_punch_hole() runs two O(R) linear
scans, allocates a throwaway punch_rl that is immediately freed, copies the
entire runlist into a new kvzalloc() array, and frees the old one.  The
loop then restarts a linear ntfs_rl_find_vcn_nolock() scan from index 0.

When iomap_write_delalloc_release() invokes ntfs_write_delalloc_punch()
across many clean gaps between dirty folios, total work scales as O(K * R)
with repeated full-runlist copies (spilling to vmalloc() above PAGE_SIZE)
under i_rwsem, invalidate_lock, folio_lock(), mrec_lock, and runlist.lock.

Since turning LCN_DELALLOC into LCN_HOLE frees no on-disk clusters, using
__ntfs_attr_find_vcn_nolock() for the initial lookup and converting and
coalescing runs in place would avoid punch_rl and per-run reallocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D8
