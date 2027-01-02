Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890082;
	b=tC8zVz/5uBjgpIFnrYpbM8OMSSABoXlPAHhoZvLdmTxXQplruTdGsLrPTBPu6NS+q2as
	 wUalQ2yA5sR3Q44BTNiNT4LkdL7da5LFEg7ERkuigc84NW8TS/wp4dfaXd5T3eaOoNJfp
	 mg7iTDRc6R98/swsdNNDpncgHkmaDIbRvrictxxMpsXsGYwUBkRhmC5RQjJJJkPVNvMJs
	 bN3fnWueoL0nlJgLyse5AGYYlg8oPuk1OBGpN9FX6SQ+LMjRdUdmd2yNNNIernKxkUkX1
	 63kgl2rF28hTsbBg1YPENaZrYZWMEkUBVtJg/DnbE+RMCMi4HVvSaOOq7wauNygGHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890082;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kl+f6FvIe0eMxXbD/ekyu+wRieYgJ3OtEySP5LAR4XA=;
	b=mn2024rE09G6Icf8ncn9ZwaJiBwIUqAOdDkKDq7NYFyP1saDQGqZCrkvIxpc2JfA7y/B
	 ILSAaHXGmJJRtKcgqnLTslcvnaTNs3UNXsMEAf+Uy0vfkO8PkyToJeEX1303A3M67q2li
	 D+QaMe5k/n+bNa8XpBqmuNsvsvkqlFud852twHDMkodwoDibTNF8j4lLUy6CeH3AISJ9s
	 2nlYZhjrKf1bQWD6NqfUCRoZEUZ8Ed6tepFxAg58Y4U/cF07YswtWaEdoc0I421CWLId3
	 OxCDqv54p6YuGijvTfgNlOVc4J/LMRKcNiEvS9KkcMG5eyBJeH8kWx48loxXQUJOWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Pouncz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEC4606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9Pouncz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AD61F000C4;
	Sat,  2 Jan 2027 11:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890082;
	bh=kl+f6FvIe0eMxXbD/ekyu+wRieYgJ3OtEySP5LAR4XA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K9PounczIYk908pXEHPPdW+Daq+BR2mGjb0BTurNMDUAEpz2ObVLdbFJoGSceU1Fe
	 NHrtuZLlJv7W9oVLbhSmkag2Ojad/W7I4p5ZJ98vlybNBajo8tw24wLgKTSMELtXwK
	 P8C8s/GnJMd9s5WI2RHqy9yOAUPDZ9QI9FxjD1Hd3Oc206PLpcHwHyxh1+qeQYkyIk
	 fiNjYqqD/LB+T2ta6QZfwS1zdempU+ggGbZwBVX6C5ZwkBalz5Ax0CktAlW9xe1ayo
	 VyVxniHrcLkxn4PXqR7VqyMJSIeHD4Ir9i4sOEfbTBtkNjcugLMJEa4ZeIFCevHu4E
	 li/AVRXsPv9SA==
Message-ID: <sashiko-outbox-295359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: report physical address of resident extents in
 fiemap
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102112752.3930769-1-baolin.liu@linux.dev>
References: <20261224151752.665884-1-baolin.liu@linux.dev>
 <20270102112752.3930769-1-baolin.liu@linux.dev>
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
Date: Sat, 02 Jan 2027 11:41:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: holding mrec_lock across copy_to_user() in
  ntfs_fiemap_iomap_begin()
- [Medium] ntfs: resident fiemap omits FIEMAP_EXTENT_ENCODED for
  MST-fixed MFT data
- [Medium] ntfs: ntfs_read_iomap_begin_resident() uses base_ni->mft_no
  for extent MFT
- [Medium] ntfs: off-by-one cluster adjacency check in
  ntfs_read_iomap_begin_resident()
- [Low] ntfs: repeated MFT runlist lock and linear scan in resident
  fiemap
--

commit 6d861a8f654668d37338903529b953ca9a2dc687
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: report physical address of resident extents in fiemap

This commit adds a dedicated iomap begin callback for fiemap so that
resident NTFS attributes report their on-disk byte offset inside the $MFT
data attribute instead of physical address 0, splitting extents where MFT
record clusters are not contiguous.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 5a1a51e1c795a..226398cca3ec6 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -80,8 +80,28 @@ const struct iomap_write_ops ntfs_iomap_folio_ops =3D {
>  	.put_folio =3D ntfs_iomap_put_folio,
>  };
> =20
> +/*
> + * ntfs_mft_lcn - look up the cluster holding a byte of an MFT record
> + * @vol:		volume the record belongs to
> + * @file_ofs:		byte offset into $MFT
> + *
> + * Return the logical cluster number, or a negative LCN_ code.
> + */
> +static s64 ntfs_mft_lcn(struct ntfs_volume *vol, u64 file_ofs)
> +{
> +	struct ntfs_inode *mft_ni =3D NTFS_I(vol->mft_ino);
> +	s64 vcn =3D ntfs_bytes_to_cluster(vol, file_ofs);
> +	s64 lcn;
> +
> +	down_read(&mft_ni->runlist.lock);
> +	lcn =3D ntfs_attr_vcn_to_lcn_nolock(mft_ni, vcn, false);
> +	up_read(&mft_ni->runlist.lock);
> +	return lcn;
> +}

[Severity: Low]
Can this avoid taking mft_ni->runlist.lock and linearly scanning the $MFT
runlist on every cluster in the loop below?

ntfs_attr_vcn_to_lcn_nolock() calls ntfs_rl_vcn_to_lcn(), which walks from
rl[0] on each lookup.  When vol->cluster_size < vol->mft_record_size,
calling ntfs_mft_lcn() per cluster repeats both the linear scan and the
volume-global rw_semaphore round-trip.  Holding mft_ni->runlist.lock once
and using __ntfs_attr_find_vcn_nolock() would give rl->length directly via
binary search.

[ ... ]

> @@ -132,6 +152,59 @@ static int ntfs_read_iomap_begin_resident(struct ino=
de *inode, loff_t offset, lo
>  	iomap->inline_data =3D kattr;
>  	iomap->offset =3D 0;
>  	iomap->length =3D attr_len;
> +	if (fiemap) {
> +		/*
> +		 * A resident value is stored inside an MFT record, that is in
> +		 * the $MFT data attribute.  Report where the part of the value
> +		 * starting at @offset lies.  With clusters smaller than an MFT
> +		 * record the record can occupy clusters that are not adjacent,
> +		 * so follow the clusters of the record and end the mapping
> +		 * where they stop being adjacent on disk.
> +		 *
> +		 * On disk the last two bytes of every 512-byte sector of the
> +		 * record hold the update sequence number in place of file
> +		 * data, so the reported range is not a verbatim copy of the
> +		 * data across sector ends.  The extent is reported as data
> +		 * that is inline with metadata.
> +		 */

[Severity: Medium]
Does reporting this on-disk offset without FIEMAP_EXTENT_ENCODED violate
the FIEMAP contract?

Documentation/filesystems/fiemap.rst allows applications to read extent
data directly from an unmounted block device whenever
FIEMAP_EXTENT_ENCODED is clear.  Because pre_write_mst_fixup() overwrites
the last two bytes of every 512-byte MFT sector on disk with the update
sequence number, an offline consumer reading fe_physical for a resident
file that crosses a sector boundary silently gets corrupted bytes.

iomap_to_fiemap() only sets FIEMAP_EXTENT_DATA_INLINE for IOMAP_INLINE.
Handling resident inodes directly in ntfs_fiemap() with
fiemap_fill_next_extent() (or adding an iomap flag for
FIEMAP_EXTENT_ENCODED) would let ntfs set FIEMAP_EXTENT_ENCODED.

> +		struct ntfs_volume *vol =3D base_ni->vol;
> +		u64 file_ofs =3D ((u64)base_ni->mft_no << vol->mft_record_size_bits) +
> +			       ((u8 *)kattr - (u8 *)ctx->mrec) + offset;

[Severity: Medium]
Should this use ctx->ntfs_ino->mft_no instead of base_ni->mft_no?

When a resident attribute lives in an extent MFT record via an
ATTRIBUTE_LIST, ntfs_attr_lookup() -> ntfs_external_attr_find() updates
ctx->mrec and ctx->ntfs_ino to the extent record while base_ni still
points to the base record.  Combining base_ni->mft_no with an offset
inside ctx->mrec then reports fe_physical inside the wrong MFT record and
checks contiguity against the base record's clusters.

> +		loff_t len =3D min_t(loff_t, attr_len - offset,
> +				   vol->cluster_size -
> +				   ntfs_bytes_to_cluster_off(vol, file_ofs));
> +		s64 lcn;
> +
> +		lcn =3D ntfs_mft_lcn(vol, file_ofs);
> +		if (lcn < 0) {
> +			err =3D lcn =3D=3D LCN_ENOMEM ? -ENOMEM : -EIO;
> +			goto out;
> +		}
> +
> +		/*
> +		 * @len starts inside the first cluster of the mapping, so the
> +		 * cluster at @file_ofs + @len is the one after the
> +		 * @len / cluster_size clusters that follow it.
> +		 */
> +		while (len < attr_len - offset) {
> +			s64 next_lcn =3D ntfs_mft_lcn(vol, file_ofs + len);
> +
> +			if (next_lcn < 0) {
> +				err =3D next_lcn =3D=3D LCN_ENOMEM ? -ENOMEM : -EIO;
> +				goto out;
> +			}
> +			if (next_lcn !=3D lcn + 1 + (len >> vol->cluster_size_bits))
> +				break;
> +			len +=3D vol->cluster_size;
> +		}

[Severity: Medium]
Is this adjacency check off by one when file_ofs is cluster-aligned?

When ntfs_bytes_to_cluster_off(vol, file_ofs) is 0 and
attr_len - offset > vol->cluster_size, len starts at vol->cluster_size, so
lcn + 1 + (len >> vol->cluster_size_bits) evaluates to lcn + 2 on the
first iteration instead of lcn + 1.  As a result, contiguous clusters are
spuriously split into single-cluster extents, while a 1-cluster gap
(next_lcn =3D=3D lcn + 2) is falsely merged into one extent covering the
unrelated cluster at lcn + 1.

Tracking an expected_lcn starting at lcn + 1 and incrementing it per
iteration avoids the off-by-one.

[ ... ]

> @@ -302,6 +376,16 @@ static int ntfs_read_iomap_end(struct inode *inode, =
loff_t pos, loff_t length,
>  DEFINE_IOMAP_ITER_NEXT_END(ntfs_read_iomap_next, ntfs_read_iomap_begin,
>  		ntfs_read_iomap_end);
> =20
> +static int ntfs_fiemap_iomap_begin(struct inode *inode, loff_t offset, l=
off_t length,
> +		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
> +{
> +	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
> +			srcmap, true, true, true);
> +}
> +
> +DEFINE_IOMAP_ITER_NEXT_END(ntfs_fiemap_next, ntfs_fiemap_iomap_begin,
> +		ntfs_read_iomap_end);

[Severity: High]
Can passing keep_mrec_lock =3D true here deadlock on base_ni->mrec_lock?

Previously a resident attribute always returned a single extent, so
fiemap_fill_next_extent() only ran after the iomap_iter() loop exited and
ntfs_read_iomap_end() had released base_ni->mrec_lock.  Now that a
resident attribute can split across multiple extents, the second iteration
returns with base_ni->mrec_lock held and iomap_fiemap_iter() copies the
previous extent to userspace under that lock:

iomap_fiemap()
  ntfs_fiemap_iomap_begin()             /* 2nd split extent */
    mutex_lock(&base_ni->mrec_lock)
  iomap_fiemap_iter()
    iomap_to_fiemap() -> fiemap_fill_next_extent()
      copy_to_user()
        <page fault on mmap of same file>
          mmap_read_lock()
          filemap_fault() -> ntfs_read_folio()
            ntfs_read_iomap_begin_resident()
              mutex_lock(&base_ni->mrec_lock)  <-- deadlock

Any unprivileged user with read access can trigger this by passing an
fm_extents buffer backed by an mmap() of the same resident file, which
also inverts the mmap_lock -> folio_lock -> mrec_lock ordering.  Since
iomap_fiemap() never accesses iomap->inline_data, ntfs_fiemap_iomap_begin()
can pass keep_mrec_lock =3D false and use DEFINE_IOMAP_ITER_NEXT without
ntfs_read_iomap_end, matching ntfs_seek_iomap_next.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102112752.3930=
769-1-baolin.liu@linux.dev?part=3D1
