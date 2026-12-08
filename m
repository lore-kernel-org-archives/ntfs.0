Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698210;
	b=S2+Nt5/2KmLpA4ImWrqhN5EREDkWQtQInKw2uvwLu8EGLw1Jyo32ewhce38csVp0qRJf
	 ZHsFIQku+84VQqmI/zOp6ySBtvGh+FQbAN0+mc6ja8HNIVVM67eyR2X6O2gqfUU9smYho
	 SdmFDDNQiYGNh9KUNwxNReUnQrmLD3CHjukqP/KLOor0ysgRmoV/kbqQjasylx2U7FAjI
	 RGDe8xbXuBfPsV30cQVvSYkq39L5Y+t/VbuNw07StFAIZsYDH45Q9Kds6+Dnc18hckOVP
	 Rmh9w1LYbxJu0RIjZwBqLl8JNCSrHkHzFiGJcSzB4YxvcnbbXXoRGS6TgMRWNuDS+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hqnc1Kh2iUbxg6+4SZBT5vWbAoqGl8iQhgi7Pm6nyY4=;
	b=hKafARNApJKRu8mL5kBIFwCZ6CfbwP6fOy/SzF3D6GbAjTFUkkfQa+MZP0u0q7C0qWNB
	 xJOVkiXqXmhBNPtufHeZY921kZPTE5ns4ftT/IqztAKilsvIZ9TwDleZegMP+ZBRzPOKx
	 erBC3IV8Ddohy4f+Ux5h1nyM69z3zxADAaPT14JGOepArgUF3QZrDagHQYQCsIZBT94pz
	 sOLnUqsIPCDMm/Ym1r1pvlDX/A9O20PppLLy1ur96embT7SVXTmmpMUH31i1fx63474I3
	 lhCUHsWjHWQRV3N69uhzPqhBopBFNyVwmj4MQt0wlnB0fJAwLT2lfjkS13sqXyPQ9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBJetZkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05B6606A32F
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 02:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBJetZkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FB01F00A18;
	Tue,  8 Dec 2026 02:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698210;
	bh=Hqnc1Kh2iUbxg6+4SZBT5vWbAoqGl8iQhgi7Pm6nyY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBJetZkRWi/IU80sqvizpbnsmiKblmHqRSllHc7U9zXabbAmbWTyu+Xa8wSYpUOuJ
	 +4aYfbve6JtgX3hNp1u7logTzP4gesgWblS4KVpdN/t8Q/xgXirw9TyedAxHQyOAtb
	 EjV5/abLu01TpL+D/R7sZvvZVcHXZrBROxAPqa/lgR5bXXNrNlRuy5zHGeuJ4TEshc
	 XIF7nW3YmQ0kyhZfcO7YX/LgOblRfnepM+takVzr+j84GgbEExrVo3E0qCj1xygWct
	 kck2V/EoasQwTJSsD9CIiW772pB+QHQVPMq/n51S1/PzdF3p09gCXCfW7Txf2INNKz
	 nDywaUgaM1g6Q==
Message-ID: <sashiko-outbox-255661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: write new sizes before freeing clusters when
 shrinking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me>
References: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me>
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
Date: Tue, 08 Dec 2026 02:50:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_truncate_i_locked() leaves VFS i_size stale
  on shrink failure
- [Medium] ntfs: ntfs_non_resident_attr_shrink() unconditionally raises
  data_size
--

commit 85a3d59f005e5830f359fe3756761ebe043a3968
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write new sizes before freeing clusters when shrinking

This commit reorders ntfs_non_resident_attr_shrink() to write data_size and
initialized_size and drop page-cache folios before freeing clusters, and
updates ntfs_setattr_size() to sync vi->i_size from ni->data_size on error.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 543354720483f..89a4ca6335342 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4480,6 +4480,53 @@ static int ntfs_non_resident_attr_shrink(struct nt=
fs_inode *ni,
> =20
>  	if (first_free_vcn < 0)
>  		return -EINVAL;

[ ... ]

> +	/* Update data and initialized size. */
> +	ni->data_size =3D newsize;
> +	ctx->attr->data.non_resident.data_size =3D cpu_to_le64(newsize);
> +	if (newsize < ni->initialized_size) {
> +		ni->initialized_size =3D newsize;
> +		ctx->attr->data.non_resident.initialized_size =3D cpu_to_le64(newsize);
> +	}
> +	mark_mft_record_dirty(ctx->ntfs_ino);

[Severity: Medium]
Can this unconditionally raise ni->data_size and the on-disk data_size when
newsize > ni->data_size?

When a buffered write fails on a file with FALLOC_FL_KEEP_SIZE clusters past
old_data_size followed by a trailing preallocated hole (so old_data_size <
end < old_alloc_size < ni->allocated_size), ntfs_write_rollback() computes
keep =3D max(new_data_size, old_alloc_size) and calls
__ntfs_attr_truncate_vfs(ni, keep, keep) -> ntfs_non_resident_attr_shrink()
with newsize =3D=3D keep > ni->data_size.

Because this write now happens before cluster freeing and mapping-pairs
updates, a failure in any of those steps returns with ni->data_size and the
dirty MFT record already inflated to keep.  ntfs_write_rollback() then skips
ntfs_attr_set_data_size() and calls i_size_write(vi, ni->data_size), silent=
ly
extending the file past both its previous size and the failed write.

Guarding the data_size update with "if (newsize < ni->data_size)", matching
initialized_size, avoids inflating it while still ensuring data_size <=3D
allocated_size before clusters are freed.

[ ... ]

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 31ff35176e05b..de82f9de3f9ce 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -515,7 +515,12 @@ int ntfs_setattr_size(struct inode *vi, struct iattr=
 *attr)
>  		err =3D ntfs_truncate_vfs(vi, attr->ia_size, old_size);
>  	}
>  	if (err) {
> -		i_size_write(vi, old_size);
> +		/*
> +		 * A shrink writes the new size before it frees the clusters
> +		 * past it, so a failure can come after the size changed.
> +		 * Stay on the durable size, as ntfs_write_rollback() does.
> +		 */
> +		i_size_write(vi, ni->data_size);
>  		goto out_unlock_mapping;
>  	}

[Severity: Medium]
Does ntfs_attr_truncate_i_locked() need the same error-path i_size sync when
shrinking a non-resident attribute inode?

fs/ntfs/attrib.c:ntfs_attr_truncate_i_locked() {
    ...
	if (NInoNonResident(ni)) {
		if (newsize > ni->data_size)
			err =3D ntfs_non_resident_attr_expand(
					ni, newsize, 0, holes, locked_ni);
		else
			err =3D ntfs_non_resident_attr_shrink(
					ni, newsize, locked_ni, false);
	} else
		err =3D ntfs_resident_attr_resize(ni, newsize, 0, holes);
	if (!err && NInoAttr(ni))
		i_size_write(VFS_I(ni), newsize);
    ...
}

Callers such as ntfs_write_ea() and ntfs_attrlist_update_locked() shrink
non-resident attribute inodes through ntfs_attr_truncate_i_locked().  If
ntfs_non_resident_attr_shrink() fails after writing the smaller ni->data_si=
ze
and truncating the page cache, VFS_I(ni)->i_size stays at the old larger
size while ni->data_size and the dirty MFT record hold newsize.

A later retry with the same newsize returns 0 immediately at "if
(ni->data_size =3D=3D newsize)" without repairing i_size, leaving
ntfs_inode_attr_pread() bounding reads against a stale i_size_read(vi).
Calling i_size_write(VFS_I(ni), ni->data_size) whenever NInoAttr(ni) is
true, even when err is non-zero, would keep VFS i_size synchronized with the
durable attribute size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-ntfs-shrin=
k-size-order-v1-1-37df51d006a7@proton.me?part=3D1
