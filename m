Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087914;
	b=GSxPLZHqredyEH7pbhkpKBbsajxQl/7Q5v/KQtTjAgyTiLgUPD3+0LDhU+MNUYdc9mug
	 JdvVMRp0oIsKH5S2FV9IBQLZ5++qzOzdz34GPRPY9sACOyY7gk397Z3SmJ8kSNK3Rg0ai
	 l3odEI5g7D+ehMs1m8m6wctPfThN4jPj/ba8wkAJztTPvXHV9/2pQoYquNulkLAKC1f/H
	 tgk+SlTKqZiKjt7bULwawbWjAP0MYV6yuZ9ojbHpmPg+FoSmeNrfYaG2kUeHk6tzpDkVa
	 W+Exe2qKj4zNiNgN64exb5Fe9/LUz/moqN5Fb0WZ/GaZZfClAkcD4S8IR9DvCgFpFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVMrgejlDedf3E41xUAQzCwHh61fgCpLmCssUSMLtZg=;
	b=AxwMQ9Ov5+U6Wzuc0C7eh3vmBqvo3hLY9PXcRyWntCTgop2VDoECu989WFe8aKuc0kEp
	 ay6V46ReQSdZyUMVw5BVINsUij6HGm4jaTzhxUCxJiqa44+/cZgWbBo52EH5VUrjQo3Lu
	 745BwBX6XNEX1+MvaiqN8kIWaUJda/Qzj9jV+I9WVxYY9W6oda/tQ/ncxQqXDmWiSM7BL
	 gXErdILebCGxHAGDFKyws0qmuRsX+2ajYzPGXLmmiM1jc2sTlzpFdN0Wd+xmEnquFP43S
	 d7YldfooLRfufb+WOlMP3S+XaZM4DSRs4ysSr+ia5Cqw7YS/FOXa+FEIkQJq6kzkyKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3tBHeLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEB6606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 04:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3tBHeLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A111F000D9;
	Thu, 24 Dec 2026 04:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087914;
	bh=NVMrgejlDedf3E41xUAQzCwHh61fgCpLmCssUSMLtZg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Z3tBHeLmiBhq7g3EQZuNv/+1QHhCc1uThB8CgR1ZJ27kbZUQs4KIorvlZilwfWFA6
	 lRaKCQN+M+aVzxCCnsDAQ8jiivc7KNaOewrpnoqm32i7qQA8bmIIsNBeyhEPJrvunf
	 8W404EUFz7fDIGUg4sQyLEOG4TiiozIewjW3kh9YOQcxpMZo/FiuMpD72CCXoN//oF
	 KLQAFUPz5pyq9vC1jRmajoSnSaEhOiArN322YSSba6sKMoh7Dkc4AX+xj73KM+HkJq
	 uSV5VU09EiKvKN5o0t4TlvDyCcsgDT4HLYPaiQyCRbXcDB+YXcBkgUTz2sxZdp29R6
	 ziW5yV2TVkLhA==
Message-ID: <sashiko-outbox-286884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fs/ntfs: fix invalid name_offset when an attribute
 becomes sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhu Tianhao" <zhutianhao75@hotmail.com>, ntfs@lists.linux.dev
In-Reply-To: <SY0P300MB03126739BB051930E2F33FA1DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
References: <SY0P300MB03126739BB051930E2F33FA1DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM>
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
Date: Thu, 24 Dec 2026 04:51:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs/ntfs: 8-byte mp_ofs rounding bypasses 8-byte space check on
  sparse upgrade
- [Low] fs/ntfs: commit message misnames
  ntfs_non_resident_attr_value_is_valid()
--

commit a775a94e74fc0320f016170388007c6a8dce90d1
Author: Zhu Tianhao <zhutianhao75@hotmail.com>

fs/ntfs: fix invalid name_offset when an attribute becomes sparse

This commit adds ntfs_attr_set_sparse_layout() and uses it in
ntfs_attr_update_meta() to recompute name_offset and mapping_pairs_offset
from the non-resident header size when toggling ATTR_IS_SPARSE, instead of
shifting both offsets by 8 bytes.

> Note that ntfs_attr_record_is_valid() (a83e82b0ec3a, "ntfs: validate
> non-resident attribute offsets") deliberately validates name_offset only
> when name_length is non-zero, because name_offset =3D 0 is valid for an
> unnamed attribute.

[Severity: Low]
Commit a83e82b0ec3a ("ntfs: validate non-resident attribute offsets")
modified ntfs_non_resident_attr_value_is_valid(); there is no
ntfs_attr_record_is_valid() in fs/ntfs/.

[ ... ]

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc786..2cf865ce45acb 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -3767,6 +3767,34 @@ int ntfs_attr_record_move_away(struct ntfs_attr_se=
arch_ctx *ctx, int extra)

[ ... ]

> +static void ntfs_attr_set_sparse_layout(struct attr_record *a, bool spar=
se)
> +{
> +	u16 name_ofs, mp_ofs;
> +
> +	name_ofs =3D (offsetof(struct attr_record,
> +			     data.non_resident.compressed_size) +
> +		    (sparse ? sizeof(a->data.non_resident.compressed_size) : 0) +
> +		    7) & ~7;
> +	mp_ofs =3D (name_ofs + a->name_length * sizeof(__le16) + 7) & ~7;

[Severity: High]
Can rounding mp_ofs up to an 8-byte boundary bypass the space check in
ntfs_attr_update_meta() and corrupt the MFT record?

ntfs_non_resident_attr_value_is_valid() allows 2-byte-aligned
mapping_pairs_offset as long as attr_len - mp_offset >=3D 8, so rounding
mp_ofs up can grow mapping_pairs_offset by up to 14 bytes instead of 8.

For a named attribute in a full MFT record with name_length =3D 1,
name_offset =3D 0x40, mapping_pairs_offset =3D 0x42, and a->length =3D 0x50,
a->length - mapping_pairs_offset is 14.  This bypasses the =3D=3D 8 check in
ntfs_attr_update_meta() and sets mp_ofs to 0x50 =3D=3D a->length.

In __ntfs_attr_update_mapping_pairs(), cur_max_mp_size and exp_max_mp_size
then become 0.  Because ntfs_get_size_for_mapping_pairs() treats
max_mp_size <=3D 0 as INT_MAX, mp_size is clamped to 0, the MFT record is
marked dirty, and ntfs_mapping_pairs_build() fails with -EINVAL.

That leaves the mutated attribute dirty on disk with ATTR_IS_SPARSE set
and no mapping-pairs space.  On an image where a->length is not 8-byte
aligned, mp_ofs can even exceed a->length.

Computing the new mp_ofs before mutating the attribute, checking
a->length <=3D new_mp_ofs in ntfs_attr_update_meta(), and passing the
actual growth to ntfs_attr_record_move_away() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SY0P300MB03126739BB=
051930E2F33FA1DE26A@SY0P300MB0312.AUSP300.PROD.OUTLOOK.COM?part=3D1
