Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900695;
	b=bd+1c2+xFySPonhVa0NCYMT0MY3gDs3F5Cwq+cPnUC59MprroB99/xRJ55Xkg+z6Pc82
	 n5Ho6vGsDqRw4HKcN9I5xsFh+r5OO8ax1pN3rkBcZy/wiAdpqpydBfmd5UhDmKUZw36Bn
	 pPe0RdaI5t7pl0ScUsyx8XFwVEjkSGIqZO1kirxDNe9RGxSN/QYZlLpFTnW8psPg9l8D+
	 MWpHVsSHGaBI8DKVsNMpJNH2wa8gdAFGSi/eEvoF4Wb2X1e0xGeOHVNFSKr7HDzipFXuJ
	 2GVmlH6CKgheAG9jCJ3opbktfbYRjUMf91buckfdyygsv3yLCFBZQ7eoAcqwHr9qIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IV/BKKUNXGMtCIRkMGsyR8G28pDlTvSCVvfemtVB5Fc=;
	b=JxHi/CifHt+2eh8mRTD7CPFRv7PP3LGQJ+GnJi4KuV6JtX7kJyCoTMphZCE/gy7ucgRP
	 uaspgsfB1BnQJso+MDfP893jk5HPk9oedeubZ2lAZsvFppMpmER+Xpej4oEfZbA1b1Kk5
	 vfY12FpjJtcwauFPLmI7aPkE+lGDwSiW39614iNgL4UK428q7ZG8DhXsHbthqA4OIx63z
	 mnCwTeCWHMitsMzZMH3Rq+dXCaN52mjvWrLhKxVGqWniUT33SN9B4aVEhb+Za/sjxKV8J
	 gDE1QT9Wvhgrc8mDIIQcOWg/VCV3CZc31dfHb8bDBxY6AnufnS7wMosR7UrtyQOMInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oemQihgA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F7A606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 00:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oemQihgA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C091F000D9;
	Tue, 22 Dec 2026 00:51:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900694;
	bh=IV/BKKUNXGMtCIRkMGsyR8G28pDlTvSCVvfemtVB5Fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oemQihgA1/qcsMwDtf6bOcFGjOMQR3+4x/z2a1WMTu/6q/FaWdvoUtf6yMNPF8uko
	 4eSQAxeoXxnufYPiSN3AAe340XC0ktPsdPourUF9t8DHIsoEjtGOTVgUCSP7Lfi6zY
	 7h5qEciMio5WSQ+BCcdRpKfJHhQGdyi/hRV3hBjMU0mLq98/Jr8EioBOnw0Sw+p5Gw
	 3dVtOn5ynZ41S+01k6eQtoXJl73Xrb93t3jpHMMO1WJT1sRP30j/wjbT7tWnJUMmO5
	 AQ3f5IphR1PP7e5zZKRmJY+g6PZEgOk9FKdfKRjKcuDznlRuVCkn+2e2DncMjbCLfE
	 JlsCjblrYBD+w==
Message-ID: <sashiko-outbox-283575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/11] ntfs: check that a one-cluster extent covers
 its attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-10-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
 <20261222-b4-ntfs-compress-fix-v6-10-3390e58438d8@proton.me>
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
Date: Tue, 22 Dec 2026 00:51:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_read_inode_mount() skips $MFT runlist check when
  highest_vcn is 0
- [Medium] ntfs: non-base extent with lowest_vcn 1 and highest_vcn 0
  bypasses validation
--

commit 525f0852995a196ed142421bd1ed99af9f5a7ede
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check that a one-cluster extent covers its attribute

This commit updates ntfs_mapping_pairs_decompress() to treat a
highest_vcn of zero like any other extent when vcn is 1 and to require
single-extent coverage otherwise, and removes the highest_vcn !=3D 0 guard
from ntfs_attr_map_whole_runlist().

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c7c23bbe53174..362d0d32b4dca 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -3540,7 +3540,7 @@ int ntfs_attr_map_whole_runlist(struct ntfs_inode *=
ni)
>  		ntfs_error(sb, "Couldn't find attribute for runlist mapping");
>  		goto err_out;
>  	}
> -	if (not_mapped && highest_vcn && highest_vcn !=3D last_vcn - 1) {
> +	if (not_mapped && highest_vcn !=3D last_vcn - 1) {
>  		err =3D -EIO;
>  		ntfs_error(sb,
>  			"Failed to load full runlist: inode: %llu highest_vcn: 0x%llx last_vc=
n: 0x%llx",

[Severity: Medium]
Does ntfs_read_inode_mount() need the same update for $MFT/$DATA?  It
still guards its completeness check with highest_vcn:

fs/ntfs/inode.c:ntfs_read_inode_mount() {
	...
	if (highest_vcn && highest_vcn !=3D last_vcn - 1) {
		ntfs_error(sb, "Failed to load the complete runlist for $MFT/$DATA. Run c=
hkdsk.");
	...
}

With this change, a damaged $MFT/$DATA attribute with a one-cluster base
extent, highest_vcn =3D=3D 0, allocated_size larger than one cluster, and no
second extent now gets trailing LCN_RL_NOT_MAPPED entries from
ntfs_mapping_pairs_decompress().

Mount still succeeds because highest_vcn is 0, violating the assumption
that $MFT is fully mapped at mount time; later MFT writeback in
ntfs_map_mft_io_locked() returns -EAGAIN and defers writeback instead of
failing with -EIO.

Checking whether next_vcn is still LCN_RL_NOT_MAPPED (like not_mapped
here) when highest_vcn !=3D last_vcn - 1 would catch this without
rejecting valid multi-cluster single-extent $MFT/$DATA attributes that
leave highest_vcn at 0.

> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 2815989a7cfb6..77650c2af5188 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -1034,30 +1034,31 @@ struct runlist_element *ntfs_mapping_pairs_decomp=
ress(const struct ntfs_volume *
>  				vol->cluster_size - 1) >>
>  				vol->cluster_size_bits) - 1;
>  		/*
> -		 * A highest_vcn of zero means this is a single extent
> -		 * attribute so simply terminate the runlist with LCN_ENOENT).
> +		 * A highest_vcn of zero is right for an extent of one cluster.
> +		 * With any other length it is not set: then this has to be the
> +		 * only extent.
>  		 */
> -		if (deltaxcn) {
> +		if (!deltaxcn && vcn !=3D 1) {
> +			if (unlikely(vcn - 1 !=3D max_cluster))
> +				goto mpa_err;
> +		} else if (deltaxcn < max_cluster) {
>  			/*
>  			 * If there is a difference between the highest_vcn and
>  			 * the highest cluster, the runlist is either corrupt
>  			 * or, more likely, there are more extents following
>  			 * this one.
>  			 */
> -			if (deltaxcn < max_cluster) {
> -				ntfs_debug("More extents to follow; deltaxcn =3D 0x%llx, max_cluster=
 =3D 0x%llx",
> -						deltaxcn, max_cluster);
> -				rl[rlpos].vcn =3D vcn;
> -				vcn +=3D rl[rlpos].length =3D max_cluster -
> -						deltaxcn;
> -				rl[rlpos].lcn =3D LCN_RL_NOT_MAPPED;
> -				rlpos++;
> -			} else if (unlikely(deltaxcn > max_cluster)) {
> -				ntfs_error(vol->sb,
> -					   "Corrupt attribute. deltaxcn =3D 0x%llx, max_cluster =3D 0x%llx",
> -					   deltaxcn, max_cluster);
> -				goto mpa_err;
> -			}
> +			ntfs_debug("More extents to follow; deltaxcn =3D 0x%llx, max_cluster =
=3D 0x%llx",
> +					deltaxcn, max_cluster);
> +			rl[rlpos].vcn =3D vcn;
> +			vcn +=3D rl[rlpos].length =3D max_cluster - deltaxcn;
> +			rl[rlpos].lcn =3D LCN_RL_NOT_MAPPED;
> +			rlpos++;
> +		} else if (unlikely(deltaxcn > max_cluster)) {
> +			ntfs_error(vol->sb,
> +				   "Corrupt attribute. deltaxcn =3D 0x%llx, max_cluster =3D 0x%llx",
> +				   deltaxcn, max_cluster);
> +			goto mpa_err;
>  		}
>  		rl[rlpos].lcn =3D LCN_ENOENT;
>  	} else /* Not the base extent. There may be more extents to follow. */

[Severity: Medium]
Can a non-base extent with lowest_vcn =3D=3D 1 and highest_vcn =3D=3D 0 byp=
ass
validation and leave trailing LCN_RL_NOT_MAPPED runs?

Now that a one-cluster base extent with highest_vcn =3D=3D 0 and a larger
allocated_size inserts LCN_RL_NOT_MAPPED, ntfs_attr_map_whole_runlist()
looks up next_vcn =3D=3D 1.  If a second extent has lowest_vcn =3D=3D 1,
highest_vcn =3D=3D 0, and fewer clusters than allocated_size,
ntfs_mapping_pairs_decompress() skips the deltaxcn check and the
!lowest_vcn block, leaving the remaining clusters LCN_RL_NOT_MAPPED.

In ntfs_attr_map_whole_runlist(), next_vcn becomes 1 again, which passes
the strict next_vcn < lowest_vcn check (1 < 1).  On the next iteration
VCN 1 is already mapped so not_mapped becomes 0, ntfs_attr_lookup()
returns -ENOENT, the not_mapped check is skipped, and
NInoSetFullyMapped(ni) is set despite the unmapped tail.

Callers that rely on NInoFullyMapped(ni), such as
ntfs_non_resident_attr_collapse_range(), then mutate the runlist and
fail with -EINVAL in ntfs_mapping_pairs_build(), leaving in-memory
runlist and sizes out of sync with disk.

Rejecting highest_vcn =3D=3D 0 for non-base extents in
ntfs_mapping_pairs_decompress() or using next_vcn <=3D lowest_vcn in
ntfs_attr_map_whole_runlist() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v6-0-3390e58438d8@proton.me?part=3D10
