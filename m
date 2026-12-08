Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699950;
	b=XvuUfzw31Eki10JCQo8ZrEsdB5tVHxYjYxnWR1opoxizc+Yuqphn6DFaz2oLT6BoJCoJ
	 boE/d04ehbixniyRhD5uU1BYb401+Y44Ohb/8yBmJcwkcQJnvYAHTGzrLQG4aihh/ejmj
	 uNJo5HwjgdP/7h2cudH029TKifqsLR+Eq6u6Cx+G07MxOJqxraLiYI4d8IQcGaYzcjHZi
	 amadWDItukyTCR+YMNuk1fLstx5NkpmaK6c00qhnBziY+QfgmuWfAmMkBI1PKcUNa7yR/
	 C3+7dKICpQZVxaVL39wS+4bF+eD2+i8jqa6smgmn9HKbbnpwzy4dTacnvCWBIAC3+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cT0U+4advtLHmwxB9LSt54Z/9v01TzYVukSkKKJkJW8=;
	b=iwG+S0hxHPB9EIeumPeAROJitwY+nYuxu5nISVkTtLgcgVxJANnG49eozjeHL7qo+oPJ
	 ofp90DpekLy2pUsWUMlRcifB65nSqgNHcCgxBdcCTOaetp9LKPxSNKlVClfHSfYCQx+R0
	 +urf1VaEcCZBxqV/oNCV4M51qGrZryrq0yms9Z+lpYQMQMqmyhJXjOwD+TXRhJ4WwnztI
	 H9G+4XtAta3OAvDlpTjwWQAXZG9Zl0MysG2WiFAQwTZfo0AdECTa644fZfofIko/3U0Az
	 R4lvR9BA5C9m/oTRqzPayC1H/EC5ILf2e0pK8XuCX6ATTOqKdBt1T8YmtlRBHcEs7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+1qlgDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC65606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 03:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+1qlgDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CD51F00936;
	Tue,  8 Dec 2026 03:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796699950;
	bh=cT0U+4advtLHmwxB9LSt54Z/9v01TzYVukSkKKJkJW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B+1qlgDraeBCa2zLU2XBFj+G9zawSf1zEVaW0BmtDxXKh+sntYbDw0C6RU5eSkX6y
	 WmZn1WiycAK5Y9X1nDUM8bi+no2+DD2co6DrhOqVwwpTta4aS68cT3vNbaofc7XD/9
	 JCmN1sEyITOcR+7FTjsmyudwcTPGRpgFjPxbtm90RU6YKxt6JIG71SRlI/eRhEONDA
	 nJBxqxQEWMfhxeG+9+g+nLL01wwdFMxZkEwlI7Dk+4ZV5UxWOseKkInBbStaLi6IEN
	 YAa7wFwr/+Qkux8/Pb/U67RUyMk5/ESYffwgllm7H2ttw1WTXohGHGouWoUI8lVbAR
	 N417CAuEFPNfA==
Message-ID: <sashiko-outbox-255689@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/16] ntfs: keep delalloc reservations when a
 cluster allocation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-5-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v6-5-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 03:19:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_attr_map_cluster() leaves i_dealloc_clusters stale on
  rollback error
--

commit 40a3caa6a59e03436fadd985e9508316b91bb421
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep delalloc reservations when a cluster allocation fails

This commit stops ntfs_cluster_alloc() from resetting vol->dirty_clusters to
zero on allocation failure, and re-holds the delalloc reservation in
ntfs_attr_map_cluster() on post-allocation error paths before freeing the
clusters.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 31ee81145888f..3944e32764f43 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5613,11 +5630,15 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, =
s64 vcn_start, s64 *lcn_start,
>  		if (err) {
>  			s64 freed;
> =20
> +			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
>  			freed =3D ntfs_cluster_free(ni, vcn, clu_count, ctx);
>  			if (freed < 0 || freed !=3D clu_count) {
>  				ntfs_error(vol->sb,
>  					   "Failed to free cluster allocation. Leaving inconsistent metadat=
a.\n");
>  				NVolSetErrors(vol);
> +				/* The run keeps its clusters: drop the hold again. */
> +				if (was_delalloc)
> +					ntfs_release_dirty_clusters(vol, clu_count);
>  				goto out;
>  			}

[Severity: Low]
Does this leave ni->i_dealloc_clusters stale when ntfs_cluster_free() fails?

When ntfs_attr_update_mapping_pairs_locked() fails,
__ntfs_attr_update_mapping_pairs() returns early without recounting
ni->i_dealloc_clusters.  If ntfs_cluster_free() also fails, ni->runlist.rl
keeps the real clusters while ni->i_dealloc_clusters still counts clu_count.

Because commit "ntfs: do not subtract allocated delalloc clusters twice" on=
ly
decrements ni->i_dealloc_clusters in the !update_mp branch, this path leaves
it inflated and causes ntfs_getattr() to over-report st_blocks.  Decrementi=
ng
ni->i_dealloc_clusters alongside ntfs_release_dirty_clusters() would avoid =
it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me?part=3D5
