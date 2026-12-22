Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959026;
	b=IKRq4r9NtUh7uBPEScmE9M+Td0EC92Ykbn9WC6jEyAFYvA3n9TADgQEsRjA/FHDNqcoF
	 Op0gUZbkhVOL2DsY+/cDoOSWYSv6PmtE2qXuW6JOkBzaEJhS7i90K25r1TNfeZSNS85uz
	 Z+fhSTeLH1AzCFto6Fk7Cd8f0LEC8bgmVPxnvqj47F8CBNbM9ZhMKslSi6F3EQnifpaeF
	 FhQ5SvJdA2DJSFMc+PruQvXXfT5LQjJFm5vTEP6tfcB0j4rcspbTe+hVxqF8f45PxlRdZ
	 XuVjmdqnfu98zXwmeVD2D4xlsxh9pOZxM8nhM4q2VeMJ0aBbndcEWTrPpYrbBQ7hpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U+yPh4uLD2n4QB75VvTY6k4wofVPo4O52V2JJ2uMddI=;
	b=eE7e87e/AY8Y6S0Er4924Ddi3AKh7OU5KFBFVcxwMapiXOPeCKm2+pAjn0LUTHFiaR+p
	 QawlqkClInUOyEM8u8lh7HwNydxo/3OYdwJ6l341UHnQpay9CY7VrhlTax4n9YoIx8Mmw
	 HhsIyaWtxyDgfv9EgSV7M//lq+6FH26qPPwvOKvAnXD4JoMYkOVz14wKa15KLygooZaR9
	 5JH+QMztOHArSY4huLRUHroamgGitIEOuVJV4TiDCJQIEQL3dVx7ygKVXtLge7FgWa1L2
	 E5Qkypky1jMT51QadtALL5kPPYS+2K/WqQzZwRrFX1pRGeFjZTdcfQGD/VMY6wGv0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHycZ+jx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB008606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHycZ+jx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54AA41F000DA;
	Tue, 22 Dec 2026 17:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959025;
	bh=U+yPh4uLD2n4QB75VvTY6k4wofVPo4O52V2JJ2uMddI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IHycZ+jxqkXIWqc9Vfc3fZVH3LrP0MlL9bNWeUodlYLgttsIpoBONxUyI5z2uoSkr
	 EKbZkrbgS/6zBsZdI9Rob6YzBDWlAIu2wQMR+L1myjeauMCNHv9+yjAWnMZoHhwe5d
	 uCsg/TUL9RY5pZ4ZYSv6+xWQgk12MjHxcnTWMywrC9LdTdO6JnbIJVgJc7YkvmvyJk
	 yqt2jKMqk4juH1ytAMiqoOgpRdnQz84LK4txDtlmvyB4HqxXbi10NZLxA+PohSURtz
	 +6/mljRosTRT9ZMSCeAkAieqAMC012PRfm6Gze0Ewdg1Q+IYSzgpF3JA1oHy4i9el3
	 fo4Ej6Rk8XTSA==
Message-ID: <sashiko-outbox-284671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/16] ntfs: keep $INDEX_ROOT resident whatever
 $AttrDef says
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-16-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
 <20261222-b4-ntfs-compress-fix-v8-16-5d8186590318@proton.me>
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
Date: Tue, 22 Dec 2026 17:03:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_attr_can_be_non_resident() only checks
  AT_INDEX_ROOT
--

commit 650b545abd47b384c87dface5e8af26fca7188c7
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep $INDEX_ROOT resident whatever $AttrDef says

This commit makes ntfs_attr_can_be_non_resident() unconditionally return
-EPERM for AT_INDEX_ROOT instead of relying on the volume's $AttrDef
flags.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index d29bef4786292..9eb1bbe9d3736 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -1844,6 +1844,9 @@ static int ntfs_attr_can_be_non_resident(const stru=
ct ntfs_volume *vol,
>  {
>  	struct attr_def *ad;
> =20
> +	/* Whatever $AttrDef says: directory code reads it in the MFT record. */
> +	if (type =3D=3D AT_INDEX_ROOT)
> +		return -EPERM;
>  	/* Find the attribute definition record in $AttrDef. */
>  	ad =3D ntfs_attr_find_in_attrdef(vol, type);
>  	if (unlikely(!ad))

[Severity: Medium]
Should this check ntfs_attr_type_is_resident_only(type) instead of only
AT_INDEX_ROOT?

fs/ntfs/attrib.c already defines ntfs_attr_type_is_resident_only() for
all seven always-resident types, and ntfs_attr_value_is_valid() rejects
any of them as corrupt if they are non-resident.

On a crafted volume whose $AttrDef clears ATTR_DEF_RESIDENT for the
other six types, ntfs_resident_attr_resize() can convert sibling
attributes such as AT_STANDARD_INFORMATION or AT_FILE_NAME to
non-resident via __ntfs_attr_make_non_resident().

Once written as non-resident, later lookups hit
ntfs_attr_value_is_valid() and fail with -EIO, permanently corrupting
the inode on disk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v8-0-5d8186590318@proton.me?part=3D16
