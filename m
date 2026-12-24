Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128995;
	b=QUstLZmv8sF5XSLx5gD82T7IDyeSxj+rr2rDhk/roY1j3IpZIumMedOUFdR76czoAzwy
	 353YESsNkCcrD9OH0QFzyHB7DgvuzrUqm/OLTlFac01I31VdtWYRzN3//UwVnXRtmPCo8
	 YnNRJHP/nnIO+F1UY+VtaUySizV6jzBOS7BFouNno+KFMlzU4srkdj8MAXO5pDfxE3N8r
	 guJKtevHjBvH2wmyc7IbZM3IF0NBNjbSDS3cdgGT8LN3KsxpJcDJElPelEY06LUChH5Q6
	 HQACER6zoJqP5O4Cn31H4256HoM2+eWNNUKso3E9MPo/5P0F3c+vcBywSUiz/Gnq/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BWauFID8wT0WJEUdgxuE15g3Zg3S9K2ddtO/3OmyEng=;
	b=iYmMHtfkbL6ohXq2c9p9byEmT3t5eHVTliYMTvowoCNQSwbyfrgkqSg6nwLZpWWOGk6v
	 ytiXvJKN7SZhVRMaqzfNmTCMNQDUHzC8ALodBlTgKfuEkXi3FxUGBc8g9qd6mdNBYHnoj
	 uQHFgz1fwF+orp5H5heh4HPPIp6jKafnW7AUZ0Jg6DOc7YRCB+zFNV1/2Lywzm1r5v//G
	 NDLjko9d0W/jBAGSRmjBs1z2E0E3/rSjY+NQgZGg+q1gTcJfKW2tyo1pK1NJEw03W/UO/
	 OZcUbfUiosvpApQE+RMVTxFz1aPJFC0SIyxMOobIhlH/9BV6+G5t4OYSEBuCb3pr5JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NJb+C/Z0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56022606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJb+C/Z0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200AF1F000D9;
	Thu, 24 Dec 2026 16:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798128995;
	bh=BWauFID8wT0WJEUdgxuE15g3Zg3S9K2ddtO/3OmyEng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NJb+C/Z02nvA5iSWeRSlIqWOhl4m6HVpJCOGE00OgAaGgbTCTny79vSav7GRh7Agb
	 3W6UnD2Il+ItN9GI9HwFI2fBYMkevDFl8n9exS0cz03TCw33f3Z2tzDO4Ax6K6yQ2F
	 HAhOymUV2fNkaeNQfg0sLmi7ex+5vX62iWFbjq4MtGEgfu0BWi+97zY6PydGb4wykD
	 nfK7DmkPNwrpOidU4OiDAzV2bwYfUYXyri0iVpT60FjrJsnE4+QNlE2trpFXIuYXnV
	 SDtJ0Y89AzB3K21LX3oP0DR8KaP/sLUczjoYPG4JP+4f6L9uz69vHnK4I6ifTaiq+7
	 ieziRmeAzhQpg==
Message-ID: <sashiko-outbox-287495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ntfs: accept $BadClus:$Bad covering the last partial
 cluster
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baolin Liu" <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224160834.3280951-1-liubaolin12138@163.com>
References: <20261224160834.3280951-1-liubaolin12138@163.com>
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
Date: Thu, 24 Dec 2026 16:16:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: unused vol parameter left in ntfs_validate_badclus()
--

commit 79ea07ccde331b05d3ddf303fe87e241fad1749d
Author: Baolin Liu <liubaolin12138@163.com>

ntfs: accept $BadClus:$Bad covering the last partial cluster

This commit allows $BadClus:$Bad to cover one extra cluster when the volume
does not end on a cluster boundary, passing the expected cluster count to
ntfs_validate_badclus().

Link: https://lore.kernel.org/ntfs/DBAP190MB08704041C4667B4CE5B9D4038526A@D=
BAP190MB0870.EURP190.PROD.OUTLOOK.COM/

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index a939484a01aed..77a67e2ff4d7f 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c

[ ... ]

> @@ -1628,7 +1629,7 @@ static bool load_and_init_upcase(struct ntfs_volume=
 *vol)
>  }
> =20
>  static int ntfs_validate_badclus(struct ntfs_volume *vol,
> -		const struct runlist *runlist, s64 *bad_clusters)
> +		const struct runlist *runlist, s64 clusters, s64 *bad_clusters)
>  {
>  	const struct runlist_element *rl =3D runlist->rl;
>  	s64 next_vcn =3D 0, bad =3D 0;
> @@ -1640,15 +1641,15 @@ static int ntfs_validate_badclus(struct ntfs_volu=
me *vol,
>  	for (i =3D 0; i < runlist->count; i++) {
>  		if (!rl[i].length) {
>  			if (i !=3D runlist->count - 1 ||
> -			    rl[i].vcn !=3D vol->nr_clusters ||
> +			    rl[i].vcn !=3D clusters ||
>  			    rl[i].lcn !=3D LCN_ENOENT ||
> -			    next_vcn !=3D vol->nr_clusters)
> +			    next_vcn !=3D clusters)
>  				return -EIO;
>  			*bad_clusters =3D bad;
>  			return 0;
>  		}
>  		if (rl[i].vcn !=3D next_vcn || rl[i].length < 0 ||
> -		    rl[i].length > vol->nr_clusters - next_vcn)
> +		    rl[i].length > clusters - next_vcn)
>  			return -EIO;
>  		if (rl[i].lcn !=3D LCN_HOLE) {
>  			/* Each bad cluster is mapped to its own volume offset. */

[Severity: Low]
Can the vol parameter be dropped from ntfs_validate_badclus() and its sole
caller load_and_check_badclus()?

Replacing all vol->nr_clusters references with clusters leaves vol unused
in ntfs_validate_badclus(), which triggers -Wunused-parameter under W=3D2
builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224160834.3280=
951-1-liubaolin12138@163.com?part=3D1
