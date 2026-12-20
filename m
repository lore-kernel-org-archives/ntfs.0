Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744766;
	b=uSJ0pCPBLHxgVgESoDoLTWXwn9V5EHk8sxPNqh+5lSN6ND69nHskwJ6+fk39aIuK7al7
	 fcEYX4ayUlNjApNfjSoSEvIQN8x+ds8ANopRzISwu0oG7Gr2gaG0fi0K4++p+RsHIOZjs
	 lTS4PBKd+sN5o+8Rj9v6jIp1xJp8ZPIzRnbHxshKc4ogZ+mvCOJRVS4ocVEaPIFBXli9Q
	 RphGfAZ857z3l+LwGiKljJPct0l94pto4YuGS++FKnaq0gkAu4ai+EHCR/uAdJjHC0kdn
	 DExek63FpCuMuoEqD0TFwY2nHCgX+Ixbdoshsqia6XVkxXxPBDct4Kp5H7DNHe+YwYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7Rg8lkYakimi5Lf18VyU58+Ij6CeYNWpVSjfoM3ZL78=;
	b=3T4l7SJYRLdn/s1RQ/fdJv09oa+Px9ug0NSONzAS+OKX8mEX8utkf+mS+nXVtU3fH70o
	 uk0qLfymKObld2lBzlwztMiNi5xUzco4UeEc18WtglTDzDXKKMsPC2U5YxvoRfQLvU7oT
	 FJ2U62m95Xc3TOw5Y91zG7a/WlY0sFpCF9iTisMz5Q67LeA6QwjpPXznyzk7CePMm6UaM
	 Mi3L3a6o4jV9g7Vd3ckSDPxHzlu+Mv9rArrU4j3vGJSzXj0EjhmbYBVxsKahJ0W15EX9/
	 +i5TZqpxYrYnLDSKIJS9tHYvClaU4nuucjHZrqRZA8vYx1OnXpRjZmsj8Q2w4VoTmyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJpApStN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79D4606A31A
	for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 05:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJpApStN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D48E1F000D9;
	Sun, 20 Dec 2026 05:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797744766;
	bh=7Rg8lkYakimi5Lf18VyU58+Ij6CeYNWpVSjfoM3ZL78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JJpApStNU/RpfHzOLTKdmvtiLEPJrooX5t43BGIgD7K8mNhp5IHZEOOxgE7GeQ4Yi
	 vmUJSkJk4flwWFWCB4YFet5XdObkCW0x8CJG+rKLna7gY646swCzf4JyRo5gTdgdFK
	 Rzp57O36G198sfrLmP8/KgLl6k7It4umMYPUtECntLNlSooXoOaHj4IdViag6/4bhB
	 If2q31iJOfZ6yWh4Dg4v+3lchuZdZ01jxcyb0ZsHB+T5xALDAWQ6aXF5uEeTK0BRoj
	 b1Qv84oLRwNU/V96nyj9JSj+5M0jg1iEErrev5t/x37dnPKwEtu+PyTfQjJ22dJSLJ
	 InaA7JE3r7UPg==
Message-ID: <sashiko-outbox-280115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: map all extents if the first one has a single
 cluster
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261220051805.3370732-1-rich.varone271@gmail.com>
References: <20261220051805.3370732-1-rich.varone271@gmail.com>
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
Date: Sun, 20 Dec 2026 05:32:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_whole_runlist() skips check when
  highest_vcn is zero
- [Medium] ntfs: ntfs_read_inode_mount() skips MFT runlist check when
  highest_vcn is 0
--

commit 6393d6513f87c6fada4475e011963b1cfd6716a6
Author: Richard Varone <rich.varone271@gmail.com>

ntfs: map all extents if the first one has a single cluster

This commit changes ntfs_mapping_pairs_decompress() to append an
LCN_RL_NOT_MAPPED entry when highest_vcn is zero, one cluster was decoded,
and allocated_size covers more than one cluster.

> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 2399f4b085326..5323fbf6f691a 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1034,10 +1034,12 @@ struct runlist_element *ntfs_mapping_pairs_decomp=
ress(const struct ntfs_volume *
>  				vol->cluster_size - 1) >>
>  				vol->cluster_size_bits) - 1;
>  		/*
> -		 * A highest_vcn of zero means this is a single extent
> -		 * attribute so simply terminate the runlist with LCN_ENOENT).
> +		 * A highest_vcn of zero means that it is not set, or that this
> +		 * extent has a single cluster.  More extents can follow in the
> +		 * second case, and the allocated size tells.  Otherwise simply
> +		 * terminate the runlist with LCN_ENOENT.
>  		 */
> -		if (deltaxcn) {
> +		if (deltaxcn || (vcn =3D=3D 1 && max_cluster > 0)) {
>  			/*
>  			 * If there is a difference between the highest_vcn and
>  			 * the highest cluster, the runlist is either corrupt

[Severity: Medium]
Can ntfs_attr_map_whole_runlist() now mark an inode as fully mapped while
leaving LCN_RL_NOT_MAPPED in its runlist?

When a corrupt image has a single-cluster base extent (highest_vcn =3D=3D 0,
allocated_size > cluster_size) and is missing the continuation extent at
VCN 1, ntfs_mapping_pairs_decompress() now appends LCN_RL_NOT_MAPPED and
the lookup loop ends with -ENOENT:

fs/ntfs/attrib.c:ntfs_attr_map_whole_runlist() {
    ...
	if (not_mapped && highest_vcn && highest_vcn !=3D last_vcn - 1) {
		err =3D -EIO;
		...
		goto err_out;
	}
	ntfs_attr_put_search_ctx(ctx);
	if (err =3D=3D -ENOENT) {
		NInoSetFullyMapped(ni);
		return 0;
	}
    ...
}

Because highest_vcn is zero, the completeness check is skipped and the
function returns 0 with NInoSetFullyMapped(ni) set.  Callers like
ntfs_attr_make_resident() rely on no unmapped entries remaining, so
ntfs_cluster_free() later hits LCN_RL_NOT_MAPPED and leaks clusters.

Dropping highest_vcn from that condition catches the missing extent while
still allowing empty attributes and legacy single-extent attributes where
not_mapped stays zero.

[Severity: Medium]
Does ntfs_read_inode_mount() have the same gap when loading $MFT/$DATA?

If $MFT/$DATA on a corrupt image has a single-cluster first extent with
highest_vcn =3D=3D 0 and allocated_size > cluster_size, and its continuation
extent at VCN 1 is missing, the loop exits with -ENOENT and reaches:

fs/ntfs/inode.c:ntfs_read_inode_mount() {
    ...
	if (highest_vcn && highest_vcn !=3D last_vcn - 1) {
		ntfs_error(sb, "Failed to load the complete runlist for $MFT/$DATA. Run c=
hkdsk.");
		...
		goto put_err_out;
	}
    ...
}

Because highest_vcn is zero, the check is skipped and mount succeeds with
LCN_RL_NOT_MAPPED still in $MFT/$DATA's runlist instead of rejecting the
corrupt $MFT.

Also checking ntfs_rl_vcn_to_lcn(ni->runlist.rl, next_vcn) =3D=3D
LCN_RL_NOT_MAPPED alongside highest_vcn would catch this without breaking
legacy single-extent attributes that leave highest_vcn unset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220051805.3370=
732-1-rich.varone271@gmail.com?part=3D1
