Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890315;
	b=ARX09suKiaQ51jZ/CZM/joJd3BsqfQnk1Q6COWCnGglp6CUzjo3iDHQJg/fdi0mLOhF1
	 bqsBm0o09ZiN5z+/CwrrAS5B0oDeVY5vsl6gEDf7shMMYiKRJmIwfU/BQTj6U3v1se5CO
	 YKClbf1v2SOIlsgQ5dZfGJ0VaeVpbRI8GEmLyz5/RFOcNNnjRrtl1Kugk+Qbsydv4HQzW
	 fuR7qyu5wM24pfPUIS8fS+//VPvL5+ziHxBqFR48ph0XNKq9murQwK1S8WSyJNNrm3Xb9
	 Ca3wMUWo/9bMILFlAdVesoq7KL1voRI1KMKSLFy0Og8ODMrGKr13BSwoYuX8DMVDHqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/waGHlrrkGvGBtjKxYrSvlcJwUVk21Xz5lbds5sEjfs=;
	b=vKfOlJH05izAkzUtvD73SMn8U7j9ayp48woQCZOSC0vEgO/S6CHGtRRF1GiFBFgOEI4B
	 E8fIxr8y3XPSq+7U3fIliNj+/moRb6ZwdcVZudav+aHGVdorJ/3jRAWMrHJQkuQ9SjfWe
	 CgZNWIrWp9WmUTrCyR+/ornDZNc6jlv3moTQPYPwm+WzWPE/lkcPukoRpzKfdQaFmHid0
	 26zUNnl6w7BwTKEVzTzQUVSw554bJ+intO4Ao7f8l9wSLQ6NApqjrbaTdbzKebhNCO67I
	 EhXIFGJDCX/D/hHwgVFWGBMd47uc2a6G10Q85bziMiJN3iV/jHtPFKO2m38ADapI/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJEWpCvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DA7606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJEWpCvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2453C1F000C4;
	Sat,  2 Jan 2027 11:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890315;
	bh=/waGHlrrkGvGBtjKxYrSvlcJwUVk21Xz5lbds5sEjfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJEWpCvLTycPFF89ENgyFacv2sWdb3S9zC18WVdu36/uyd0oQ0XxOrCaMdEHgcH6e
	 V9X2Ov3bFU4k3hcfSQjs7iJ6MxMtDC2jDuqEZnxQDfvi0vmjIa64hqh82TEhW+9rDh
	 Ysbs7oJTM7nfMC8bVYgIBhII+ftVQZTkMpUzn3DZD70pbMh5mKJ3Akhd0tif2WH+MZ
	 OzhkNKMO4aOIwRS/WR5XuJwNguSnWqsiIDpOCK0erWjhiWlqSvUMD8ScBp07yMhW9b
	 CECbOvvJ6MRwy9jqA3Ultuo8KU+VTUPPqgniQ8dR5XOFPhXeZMZzOtmfJKCNMUUJBA
	 md6Ks+JlP8x6g==
Message-ID: <sashiko-outbox-295366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ntfs: enable cgroup-aware writeback
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <bf57b659557f96622880b4bae4ff250a3861a43c.1798888824.git.liubaolin@kylinos.cn>
References: <20261224151809.665945-1-baolin.liu@linux.dev>
 <cover.1798888824.git.liubaolin@kylinos.cn>
 <bf57b659557f96622880b4bae4ff250a3861a43c.1798888824.git.liubaolin@kylinos.cn>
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
Date: Sat, 02 Jan 2027 11:45:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: directory and non-stream metadata inodes miss
  AS_NO_CGROUP_WRITEBACK
- [Medium] ntfs: attribute inodes loaded in ntfs_read_locked_inode()
  miss cgroup opt-out
- [Low] ntfs: S_ISREG check in ntfs_is_system_file() bypassed by crafted
  mode bits
- [Low] ntfs: comment in ntfs_read_inode_mount() contradicts
  ntfs_read_locked_inode()
--

commit 080bfea46ad824059f32ffb44f7abf0de596b964
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: enable cgroup-aware writeback

This commit sets SB_I_CGROUPWB on NTFS superblocks and marks system files
and their attribute and index inodes with AS_NO_CGROUP_WRITEBACK so metadata
writeback stays on the root bdi_writeback.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 41f4027a9e74c..b2461e6986523 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -765,6 +765,24 @@ static bool ntfs_sparse_compression_unit_invalid(str=
uct inode *vi,
>  	return true;
>  }
> =20
> +/*
> + * ntfs_is_system_file - check whether an inode is maintained by the dri=
ver
> + * @ni:		ntfs inode; for an attribute inode its base inode is used
> + *
> + * System files such as $MFT and $Bitmap hold filesystem metadata rather=
 than
> + * file data.  They are the files that ntfs_read_locked_inode() makes
> + * immutable: $Extend with its contents, and the regular files below the
> + * first user file, which leaves out the root directory.
> + */
> +static bool ntfs_is_system_file(struct ntfs_inode *ni)
> +{
> +	if (NInoAttr(ni))
> +		ni =3D ni->ext.base_ntfs_ino;
> +
> +	return NInoExtendSys(ni) || ni->mft_no =3D=3D FILE_Extend ||
> +	       (ni->mft_no < FILE_first_user && S_ISREG(VFS_I(ni)->i_mode));
> +}

[Severity: Low]
Can a crafted $LXMOD EA on a fixed system file bypass S_ISREG() here?

If an image sets non-S_IFREG file-type bits such as S_IFIFO in $LXMOD on
$Bitmap, ntfs_ea_get_wsl_inode() loads those bits into i_mode and ORing
S_IFREG in ntfs_read_locked_inode() leaves S_ISREG() false.

$Bitmap then misses AS_NO_CGROUP_WRITEBACK (and S_IMMUTABLE), allowing its
writeback to attach to a cgroup.  Checking ni->mft_no !=3D FILE_root instead
of S_ISREG() avoids trusting on-disk mode bits for fixed system records.

[ ... ]

> @@ -1637,6 +1659,8 @@ static int ntfs_read_locked_attr_inode(struct inode=
 *base_vi, struct inode *vi)
>  	}
>  	ni->ext.base_ntfs_ino =3D base_ni;
>  	ni->nr_extents =3D -1;
> +	if (ntfs_is_system_file(ni))
> +		mapping_set_no_cgroup_writeback(vi->i_mapping);
> =20
>  	ntfs_attr_put_search_ctx(ctx);
>  	unmap_mft_record(base_ni);

[Severity: Medium]
Will ntfs_is_system_file() evaluate too early for attribute inodes loaded
during ntfs_read_locked_inode()?

When a system file such as $Bitmap or a $Extend system file has a
non-resident AT_ATTRIBUTE_LIST, ntfs_read_locked_inode() calls
load_attribute_list() -> ntfs_attr_iget() before NInoSetExtendSys() and
S_IFREG have been set on the base inode.

ntfs_is_system_file() then returns false and the attribute inode remains
cached without AS_NO_CGROUP_WRITEBACK, so later updates via
ntfs_attrlist_update_locked() attach its writeback to the dirtying cgroup.

> @@ -1917,6 +1941,8 @@ static int ntfs_read_locked_index_inode(struct inod=
e *base_vi, struct inode *vi)
>  		goto unm_err_out;
>  	ni->ext.base_ntfs_ino =3D base_ni;
>  	ni->nr_extents =3D -1;
> +	if (ntfs_is_system_file(ni))
> +		mapping_set_no_cgroup_writeback(vi->i_mapping);
> =20
>  	ntfs_debug("Done.");
>  	return 0;

[Severity: High]
Should directory index inodes and non-stream metadata attribute inodes be
marked with AS_NO_CGROUP_WRITEBACK unconditionally rather than gated on
ntfs_is_system_file()?

Because ntfs_is_system_file() returns false for FILE_root (S_IFDIR) and all
user directories and files, their AT_INDEX_ALLOCATION and non-stream
metadata attributes (such as AT_BITMAP and AT_ATTRIBUTE_LIST) remain on
cgroup writeback.

If a throttled cgroup modifies a shared directory like FILE_root, its index
and bitmap inodes attach to that cgroup's bdi_writeback.  An unrelated
cgroup calling fsync() on the directory then blocks in ntfs_dir_fsync()
while holding inode_lock(vi) across write_inode_now(bmp_vi, ...).

Index inodes in ntfs_read_locked_index_inode() are always metadata, and
ntfs_read_locked_attr_inode() can opt out all non-stream attributes
(!ntfs_inode_is_named_stream(ni)) in addition to ntfs_is_system_file(ni).

> @@ -2137,6 +2163,11 @@ int ntfs_read_inode_mount(struct inode *vi)
> =20
>  	/* Provides read_folio() for map_mft_record(). */
>  	vi->i_mapping->a_ops =3D &ntfs_mft_aops;
> +	/*
> +	 * $MFT is not read through ntfs_read_locked_inode(), so mark it
> +	 * here: its writeback is metadata I/O, not file data.
> +	 */
> +	mapping_set_no_cgroup_writeback(vi->i_mapping);
> =20
>  	ctx =3D ntfs_attr_get_search_ctx(ni, m);
>  	if (IS_ERR(ctx)) {

[Severity: Low]
Is this comment accurate?  ntfs_read_inode_mount() calls
ntfs_read_locked_inode(vi) on $MFT later in the same function on every
successful mount, which also calls mapping_set_no_cgroup_writeback().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798888824.gi=
t.liubaolin@kylinos.cn?part=3D2
