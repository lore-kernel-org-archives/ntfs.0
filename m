Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581501;
	b=mA2I8ycGsmnsnVwz7U8SB0h3nkITyX9Vt5mjxgGqmBHoH1NxmUiivfJojAlAMNqX78Uc
	 L8o6BUkGzNFgNg1Bkd601AHOWuTK75ERPGhY/P62+3FcsKjLcjHtN0xDqqRjXrmgU7fj0
	 Ts/G7AqBwnQZ/NvYxxSOdxdvLn9PSTy/Tnl/GVCLd5Jf1hxvHP+TqBBcADvwRYZplOCTz
	 GpOB1esWrM4YrhMng8w5umMZRKbKve+EAPz/2AoAlvFxkoOdvXv6mi4sdAPtBBjs5ETJQ
	 xmMafmXNC58Gp2mGS461eVa0zV2zdWWuQSZxZilMc3Ldb8N9Z4IHKaJebYjSH6Yx32Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FAk4kJ5p6S3koDksQQqEdex3vR52Ojcs+hauwg/YEs0=;
	b=wEmMLrf36zCKW+d7lBjFiUGSsgE+xMHtu5Rdh8fNqXyIwLgeYeC+Tif/G5dIMXj+Cu7R
	 4IvLt14y1VOXymuiYtI4J5x2HZN8sxkpyaJGAjFSjv/WSDRDWR4RgL11ePYDCSlQLRoxA
	 rlVE9ucdKjaixBDDG1EvYrfmEQdjkhL+3yddZqSYafAG92dRzYJmB1kFrPmKkOTZ1pFl3
	 eSQV6OW897B2BvVdetsu6XU3LkStuw9ySsKKg0ozEy9GTr54Fkq0u1k9sdRZSz1NNfXnT
	 5nx4/Oi2ip1S2lJBVr9mzZUhiaXkigqMJygvIQGMLOFKberjkGK9oTnXGe2wh0TUpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opKRQ37g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65560606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opKRQ37g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE3F1F000D9;
	Fri, 18 Dec 2026 08:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581501;
	bh=FAk4kJ5p6S3koDksQQqEdex3vR52Ojcs+hauwg/YEs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opKRQ37gnpo70oOfhWCDpVwUneKWkcGKuwiXdTho3KQp1KexGbbQ9JoICT2QNQToP
	 9z/iwG07Nl7vFVGnEgaJLOBNx/4GgMUQ7pNiGNyuR8eeK82UdO8baBPstcwk/YBIRE
	 iQEq6V4uDoaCym2jEPeuPBwRATK+RyWKA/8y1aMfUYjksa0FU/QR4MiAetMNeV4Jjt
	 RTRYs6ZP6y44kui77le/5ILfXUzJl5vdn3qmfPuAUAf4iTLdhQCUMi2zylBb7Q4Fiw
	 JgXuNVO0jWjLd2qBIKRBdkxCn946Rb7Fsezugd6NAQBhP78+/PQVb6OA+afzsOZ9O6
	 PK7fh2vRu74Gw==
Message-ID: <sashiko-outbox-276970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: use ERR_CAST() in ntfs_attr_readall()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218080911.91536-1-linkinjeon@kernel.org>
References: <20261218080911.91536-1-linkinjeon@kernel.org>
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
Date: Fri, 18 Dec 2026 08:11:40 +0000

> When ntfs_attr_iget() fails, bmp_vi already holds an error pointer.
> Use ERR_CAST() to propagate it directly without converting it to an
> error code and back, as suggested by Coccinelle's err_cast.cocci.
>=20
> Fixes: 56cc42a7b387 ("ntfs: return errors from ntfs_attr_readall")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261218085258.jNEbDpik-lkp=
@intel.com/
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080911.9153=
6-1-linkinjeon@kernel.org?part=3D1
