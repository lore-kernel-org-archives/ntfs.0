Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945370;
	b=mWG85ZB/539y3Gl9bEd7TMaTKMG6CIaLPiG+9iQyjdajhd/Qm6B/Ko9AD9iFGiXnGcX9
	 L7Wg9ExWuo2fGNtuz7j4fYwfU4E3VOAz4U1IPnqivvH2Rwa0Y58lLTQaZfurehqZYJjFL
	 lpIzypbgU77P1zHFzrxGYLVbnLoyNYk2bkB8ri6AfRT6banYhMYLiKXkpmnn+0np+D2Mx
	 vcDocxbpS8xhdvq8zpzozyyKZZhcdP0/CgxmSZ/5/QO/zh00DS8nW1VoF8X4CBavZ7djk
	 uYvCkV55vJDIApLeDr5TzL5ms3fAo78K67aBqK5+ft9ftpXJCugb7om0FuR/nrRcBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mwzNDGMfnaAvtzmrIYmwVl2j7FgkeUrY7Aj5EU04FDU=;
	b=SuTSRnTEbiZuFlYhQBBivzlkSCCkzZ58uZ7z918Nilcg1umKpdJoRqQEQ8jzC0I9g1SM
	 pc93uGtlsJOUgH7W6YAfyt3+o8Comrx9LhnzlPzYC5wTAXtu8xxyLlEYsLmINAxrY2Hwb
	 h+YOvEhtzOZkKIQyrlxf44ZvjudylO3dgZ7B9HZhyCeb6ZtywuY9lV9P/xs62IGUDwCwq
	 q6visQbseTAqYeAyhPCiotGTTMjy/UNTKoNZQSI4P1J3vKvm+GaQcoQVuXfneK7UG30BR
	 Demi1qeBF9MRil3YhyHfUwTbhjmINxYc2hdxW+bG1bXneKLO+DLlKyhH6y3thPBSAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByVVksFF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC98606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByVVksFF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD48D1F000D9;
	Tue, 22 Dec 2026 13:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945369;
	bh=mwzNDGMfnaAvtzmrIYmwVl2j7FgkeUrY7Aj5EU04FDU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ByVVksFFIEtEiajXbzretWYbDIzeBXDdPB5g+v9LDizqPPleNIj2xfwRpic9x6zS2
	 Vpe1Rycip3cSKqAIsSUc5In+dYnVvAnleGaMUPUL9Sy0TLE48t+4xS98j6QiM1A9s9
	 JaslBCCUVUpWeK5RGFUkdICskdwE7M3kNbzNPz84pJ83gKqra5/7UvhZiHTMiaoGSW
	 UimsWJPz+kwgAb53AizRQes3boZOqXFQn64v9MGh/i00Y7vaWDxfdqwbI7/9URHf7V
	 Y5cP/xdJ1PAsc66i0MsmsiPeXBHsrch5G5LztJmVP7Qn6A6Lr0r/Q89daqXs0oDR8y
	 Jip8EjOG7TtEg==
Message-ID: <sashiko-outbox-284374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/14] ntfs: allow index root resizes in compressed
 directories
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-4-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-4-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:16:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: crafted AttrDef lets compressed AT_INDEX_ROOT corrupt
  itype.index
--

commit 5eadb19e953aab22b7a0aae880ef877573fc212a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allow index root resizes in compressed directories

This commit limits the compressed-attribute check in
ntfs_attr_truncate_i_locked() and the itype.compressed.size update in
ntfs_resident_attr_resize() to AT_DATA attributes, allowing $INDEX_ROOT
resizes in compressed directories.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc1dc786..3ba1b9f87e870 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5455,7 +5457,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode =
*ni, const s64 newsize,
>  		return -EACCES;
>  	}
> =20
> -	if (NInoCompressed(ni)) {
> +	/*
> +	 * On a directory the compression flag of $INDEX_ROOT only marks new
> +	 * files for compression; the index itself is not compressed.
> +	 */
> +	if (NInoCompressed(ni) && ni->type =3D=3D AT_DATA) {
>  		pr_err("Failed to truncate compressed attribute\n");
>  		return -EOPNOTSUPP;
>  	}

[Severity: Medium]
Can a compressed directory's AT_INDEX_ROOT still corrupt ni->itype.index
when ntfs_resident_attr_resize() grows it to at least vol->mft_record_size?

When newsize >=3D vol->mft_record_size, ntfs_resident_attr_resize() skips t=
he
resident branch (including the new AT_DATA guard and the AT_INDEX_ROOT
early exit) and calls __ntfs_attr_make_non_resident().

On a crafted image where $AttrDef clears ATTR_DEF_RESIDENT for
AT_INDEX_ROOT, ntfs_attr_can_be_non_resident() returns 0.  Creating a long
filename in a compressed directory then converts $INDEX_ROOT to
non-resident.

__ntfs_attr_make_non_resident() writes ni->itype.compressed fields without
checking ni->type =3D=3D AT_DATA, overwriting the overlapping ni->itype.ind=
ex
geometry.  Subsequent lookups such as ntfs_lookup_inode_by_name() still
assume $INDEX_ROOT is resident and misinterpret its non-resident header.

Should ntfs_attr_can_be_non_resident() reject AT_INDEX_ROOT regardless of
$AttrDef, and should __ntfs_attr_make_non_resident() guard its
itype.compressed updates with ni->type =3D=3D AT_DATA?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D4
