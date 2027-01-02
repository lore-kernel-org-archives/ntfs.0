Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891540;
	b=F+qwFaMn37mBGmdsV3hReO0QL1Ht8YP8rrVDJflfXkLtwJNeGpRIml5QWlKDu971Z5im
	 vb71/1b2+GKDp5G+KCYgSUBJgeHO6BGKKyv79tNISZVte/E1Af4a6SK6SrRiwtW+lGamc
	 YAj6TJuQqIRsTOD3phwoU+ezpbh7i/v4pwY1iy5Em38ems63N2S63SISTQ+JLIHxUN2x1
	 42UTvKUAJ4p+A1SIr6wtFKmFNQVOyx9vMKLKuGvNqRd3nt5UNohqQRXLYg2HhSzCvP7Rw
	 RWVJcZx4J2LdY8sqcQTYEdQ6Z38Q1ccheaxHef3tv2D1K+3/SUuV4eGXMRXoEauQ7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SO3tXapyL6jO1dmA/RLmgd4+fPMWsag7iVCKTqUFEBk=;
	b=Gq86+vV0yOk7GSirnTpNmMGQHvaTXiYUZpfNVqfUP9AzLtGwg5vRu6mJlWshWPXiYWN7
	 pGA6PSznkDvQSCpOP58X0DsZHF/OhyM0ZyKJNgxk1jwhvZn0k44Fz8/HYAvFctDWo7orH
	 bkg5FdLu+I3CpOQ9jrFb8SnfyKU6LsfXURmVIkSvhj9T6bkPiPV8u9mOdkcE5BJ7PIXtE
	 Om5PC3sD0en4LqJVAvLR4+H7Xu7rpWrHCI+E39VzKzqq8JJ6lGr2K9b3gAhroNfu8alWM
	 j4lNw4yOrlGIJJq6UQv4JffXcj8j27sET2xPp2lW6o1zpiU4cPLDKR42bLKpP7/++XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA2gBRTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F75606A683
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 12:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA2gBRTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6F461F000C4;
	Sat,  2 Jan 2027 12:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891540;
	bh=SO3tXapyL6jO1dmA/RLmgd4+fPMWsag7iVCKTqUFEBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aA2gBRTqoH1Xg5xlMIhEySn0Lw4N/ukWrKKpG0oyS0GeA/5w1zkyFqcXo/BjkT5YO
	 0H/tYGbMLlF0o9fCyvMtf+n0aXIlA+yYB2gy8Ge92h3+Emkq6sZ0ja742e/a/UT2+u
	 qniQuHcPUojZ3XrsMImJRKdf96B/FJWT4XWKohlvRA/c9IiFOFQm5RzjdmPeXw3KSU
	 jdKuOwBVzcdaJhhXQCKezr63e4Xm/FaaebCMt4uPLEFo/DTEwsdAGxQTzu4tsXV7cK
	 tT0OzztnSmTVc8jnSUZBXO47CJqQRqXKBruphJjYtvCNteJOuKShLijBW5DEK2fhoy
	 jans4mzJ/PDYg==
Message-ID: <sashiko-outbox-295394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ntfs: write a new index block before anything leads
 to it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102115019.3681656-2-rich.varone271@gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
 <20270102115019.3681656-1-rich.varone271@gmail.com>
 <20270102115019.3681656-2-rich.varone271@gmail.com>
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
Date: Sat, 02 Jan 2027 12:05:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ntfs: ntfs_ib_write_new() truncates ia_ni to pos instead of
  pre-write i_size
- [Medium] ntfs: ntfs_ib_write_new() holds rename and $Extend locks
  across sync bio wait
- [Medium] ntfs: sync write in ntfs_ib_write_new() serializes per-extent
  single-bvec bios
- [Low] ntfs: ntfs_ib_write_new() flushes adjacent blocks if block_size
  < sector_size
--

commit be4a4dd6c75a215e958b6d63ca7e38765890cab9
Author: Richard Varone <rich.varone271@gmail.com>

ntfs: write a new index block before anything leads to it

This commit adds ntfs_ib_write_new() and uses it in ntfs_ib_copy_tail() and
ntfs_ir_reparent() to synchronously write new index blocks that extend
$INDEX_ALLOCATION, truncating the attribute back if the write fails.

Link: https://lore.kernel.org/all/20270101230052.206241-1-rich.varone271@gm=
ail.com/

> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index a294fb3491b78..5d4f449cdb44c 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -149,6 +149,33 @@ static int ntfs_ib_write(struct ntfs_index_context *=
icx, struct index_block *ib)
>  	return 0;
>  }
> =20
> +/*
> + * Write a new block at the end of the index at once: what leads to it c=
an go to
> + * disk at any time after this.  A block that was in use before has to w=
ait for
> + * the next writeback, as the index on disk can still need its old entri=
es.
> + */
> +static int ntfs_ib_write_new(struct ntfs_index_context *icx,
> +			     struct index_block *ib)
> +{
> +	s64 pos =3D ntfs_ib_vcn_to_pos(icx, le64_to_cpu(ib->index_block_vcn));
> +	int err;
> +
> +	err =3D ntfs_icx_ia_ensure(icx);
> +	if (err)
> +		return err;
> +
> +	icx->sync_write =3D pos >=3D i_size_read(VFS_I(icx->ia_ni));

[Severity: Low]
Can this flush an adjacent dirty in-use index block to disk when
icx->block_size is smaller than vol->sector_size?

Per-index validation in ntfs_index_lookup() and ntfs_read_locked_inode()
only checks block_size against NTFS_BLOCK_SIZE (512), not vol->sector_size.
On a volume with larger sectors, __ntfs_inode_non_resident_attr_pwrite()
rounds offset down to vol->sector_size.

A synchronous write at pos can therefore flush a preceding dirty block in
the same sector ahead of the MFT record.  Rejecting block_size smaller than
vol->sector_size during index validation, or aligning i_size up to
vol->sector_size before comparing with pos, would avoid this.

[Severity: Medium]
Does waiting on submit_bio_wait() here stall locks wider than the folder's
mrec_lock?

Cross-directory ntfs_rename() calls __ntfs_link() and ntfs_delete() while
VFS holds the superblock-wide s_vfs_rename_mutex.  Updates to
$Extend/$Reparse and $Extend/$ObjId also hold their singleton mrec_locks
across ntfs_ie_add() and ntfs_index_rm().

Cascading splits in ntfs_ib_split() can issue several sequential
synchronous writes in one syscall, stalling all cross-directory renames or
volume-wide reparse and object-id updates on a busy disk.

> +	err =3D ntfs_ib_write(icx, ib);

[Severity: Medium]
Will routing every extending block through sync=3Dtrue turn a single
fragmented index block into multiple serialized bio round-trips?

In __ntfs_inode_non_resident_attr_pwrite(), the sync path takes
down_write(&ni->runlist.lock), maps one contiguous runlist extent, allocates
a 1-bvec bio, and blocks in submit_bio_wait() before mapping the next
extent.

When cluster_size < icx->block_size, a fragmented 4 KiB block can take up
to 8 serialized disk round-trips under the caller's locks.  On 16 KiB or
64 KiB PAGE_SIZE kernels, each extending block also issues an isolated
synchronous bio instead of coalescing per folio during writeback.

> +	/*
> +	 * Take the block off the index, or the next try treats it as one in
> +	 * use.
> +	 */
> +	if (err && icx->sync_write && pos < i_size_read(VFS_I(icx->ia_ni)))
> +		ntfs_attr_truncate(icx->ia_ni, pos);

[Severity: Medium]
Should this truncate icx->ia_ni back to its pre-write i_size rather than
pos?

If a prior failed write left a $BITMAP bit set past i_size (such as when
ntfs_ibm_clear() fails in ntfs_ib_split() or ntfs_ir_reparent(), where its
return value is ignored), the next allocation has pos > old_i_size.

Because AT_INDEX_ALLOCATION does not use sparse holes,
ntfs_non_resident_attr_expand() allocates real disk clusters across
[old_i_size, pos + block_size) and raises i_size and initialized_size.

When ntfs_ib_write() then fails, truncating only to pos leaks the clusters
in [old_i_size, pos) and leaves uninitialized blocks marked initialized in
$INDEX_ALLOCATION.  Saving old_size =3D i_size_read(VFS_I(icx->ia_ni)) befo=
re
ntfs_ib_write() and truncating back to old_size handles both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102115019.3681=
656-1-rich.varone271@gmail.com?part=3D1
