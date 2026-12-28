Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433113;
	b=niUJu3Sm/QOXYvs/kepdoY/VQ10jp+0m6N46nwiSUJy87O+lNFUQ7NiFNjouI+XLgDQj
	 edTK616OchWIZfIPUIB9EpAxRqesA2L7p4PqxEM7iXtnIAJ/QyqDaF8SBsTiXfisQj6LW
	 tSaugdjsANr7PCOAATHkXdUnVC1dQJa3VOYlOAxpygzc6/6JN9zLQHSi/NYUI5bggW90p
	 EzTX1iAfe9mzJVTVFCFnRJO+L0kR2rqvBvyb2HQAUReEfGIE6o1gIrZj8S900X/mN5jit
	 +zXyqZqs9WfnJUmxCqZBFMTkexIaD9qyFJ0uyayr8/T3WIsIOr80tqBMnLTeJuOI7zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433113;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zcyxPkigBdA1xeP/tzWIcXAWI7PIulAtIwTTxrtfm5E=;
	b=NT1kMMsNjLzDM/nyxSZ0KaCz5Mu/+NOolSL0HSb/fxecTSzLQ1oBqY8Gv0XSRY8fFpCk
	 ir+eXLmJPYhT0uEAQqXnfB2AxgdjR35kgErVqi2hCXx+PBdXzOIK7e3widkK4TeseFG82
	 1YIoXTjVcak+Z7RS/5wgsAN+zGe56gI8Uf4URjM/n7pSYwlZsxRbIenuUGTm/pENUJooU
	 i9Ou568vR4Vr0+/IsKR1L3La3ydEp5z9ej6vFkWMNxeIybIudtDmDo84XlQeD7ii2K6Sf
	 sg+aRRN1/eEuwrCZTSY2b9GlemfwMIux4oLocPXf23YpAVw7cPMa8MMr08J1wXZZoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ7LESaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6B8606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 04:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ7LESaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5831F000D9;
	Mon, 28 Dec 2026 04:45:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798433113;
	bh=zcyxPkigBdA1xeP/tzWIcXAWI7PIulAtIwTTxrtfm5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OQ7LESaEPztUxlB3e/SVnJXwKT5dFNqdXFqvCIYWWVT7RrXD1buqIVS8bxgioofG9
	 B49rea1t+0OZ7o8f6FjiiJHZmyn6HdT3Zgm97RITAyAdlSpvGJ6sl81nOahGXprHkF
	 GLiOicyJOiTZfWbbaY5fTz8nAmncYt/7e7rGJmRG9GcKMi7ZEA1M6IaB/MLb0uCZqs
	 fo8OIPzUEsuZqgRNTqOVTKYkubZX++xkbYAVLd6cvp0IHpx91MpC7/pW79y0Iee30v
	 xiMUVMjVpsgUOB0ETSY9+P75vgE+H3VF3vzveNCCrnDpZfHt2Rs+dXoClze2OjhlDx
	 QeOf14qcilV2A==
Message-ID: <sashiko-outbox-289976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: reset $LogFile with bios and mark partial
 resets dirty
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyunchul Lee" <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261228043025.4008132-1-hyc.lee@gmail.com>
References: <20261228043025.4008132-1-hyc.lee@gmail.com>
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
Date: Mon, 28 Dec 2026 04:45:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unchecked negative LCN in ntfs_empty_logfile() allows
  volume overwrites
--

commit 8470cd14c900a8b7036e9280a08f0257a66435ac
Author: Hyunchul Lee <hyc.lee@gmail.com>

ntfs: reset $LogFile with bios and mark partial resets dirty

This commit rewrites $LogFile emptying to submit direct 0xff write bios
per run instead of going through the block device page cache, and commits
and flushes VOLUME_IS_DIRTY if a reset fails after writing to disk or
repairing $Bitmap.

> diff --git a/fs/ntfs/logfile.c b/fs/ntfs/logfile.c
> index cdc951309d0ca..0f538dd812dc8 100644
> --- a/fs/ntfs/logfile.c
> +++ b/fs/ntfs/logfile.c
> @@ -627,155 +627,139 @@ bool ntfs_check_logfile(struct inode *log_vi, str=
uct restart_page_header **rp)

[ ... ]

> +int ntfs_empty_logfile(struct inode *log_vi, bool *submitted)
>  {

[ ... ]

> +		rl =3D ntfs_attr_find_vcn_nolock(log_ni, vcn, NULL);
> +		if (IS_ERR(rl)) {
> +			err =3D PTR_ERR(rl);
> +			break;
>  		}
> -		/* If this run is not valid abort with an error. */
> -		if (unlikely(!rl->length || lcn < LCN_HOLE))
> -			goto rl_err;
> -		/* Skip holes. */
> -		if (lcn =3D=3D LCN_HOLE)
> +		/* Mapping an extent can merge runs across vcn. */
> +		offset =3D vcn - rl->vcn;
> +		len =3D min(rl->length - offset, end_vcn - vcn);
> +		vcn +=3D len;
> +		if (rl->lcn =3D=3D LCN_HOLE)
>  			continue;

[ ... ]

> +		lcn =3D rl->lcn + offset;
> +		err =3D ntfs_reset_logfile_run(bdev, page,
> +					     ntfs_cluster_to_bytes(vol, lcn),
> +					     ntfs_cluster_to_bytes(vol, len),
> +					     submitted);
> +		if (err)
> +			break;
> +	}

[Severity: Medium]
Can a crafted $LogFile with rl->lcn =3D=3D LCN_DELALLOC (-1) cause
ntfs_empty_logfile() to overwrite arbitrary volume clusters with 0xff?

ntfs_mapping_pairs_decompress() allows on-disk lcn =3D=3D -1 runs without
checking vol->nr_clusters, and ntfs_attr_find_vcn_nolock() returns any
run with rl->lcn >=3D LCN_HOLE (-2).  Since this loop only skips LCN_HOLE,
LCN_DELALLOC falls through to lcn =3D rl->lcn + offset.

If an overlapping $ATTRIBUTE_LIST extent with lcn =3D=3D -1 starts before v=
cn,
__ntfs_runlists_merge() permits the overlap because its check requires
both LCNs to be non-negative.  That yields offset >=3D 1, turning
rl->lcn + offset into a valid cluster (such as LCN 0) that gets overwritten.

When offset =3D=3D 0, lcn =3D=3D -1 passes a negative byte offset to
ntfs_reset_logfile_run(), submitting an out-of-bounds bio and marking the
volume dirty even though nothing was written.  Rejecting any run with
rl->lcn < 0 with -EIO after skipping LCN_HOLE would avoid both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228043025.4008=
132-1-hyc.lee@gmail.com?part=3D1
