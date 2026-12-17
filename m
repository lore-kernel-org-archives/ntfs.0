Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520334;
	b=K+ZwShYvQcTXVDCj0NVNcNSoaSyyZjmDu0woscXNhO1NHnvOAOMFVYZgheHCstiOqn4M
	 4y0fPG3AuNOVKDmkegN66+xLcat7Tx1FXr5i0XPozg3nZYgpj1xU/2iOamfsXbm4/SntM
	 DR4798rnBiM7BrxhIrxZsFVjj1p8RHs5ZjH7qa5+HUyUqbnzKtTfsSouLKwFi7QIX7Ccs
	 mumX4iXCNP+dKET8KZxIHDdwqd157EL1gplYUIl74U786gFDcxrxw5n3+ANoKH//cH7nZ
	 LkdK9Qb/8BwwUdSOsgqJc2ODcg62kcYeyCX1lu78Jb54+2aVJdLNQG+PpbLBZrReL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1N+XFi1Tw2ZbWriiFCW9OAtMbcjudMpuTkU2mPMq+M=;
	b=Go1a8NdfH+Tr0XjLuuGjI6kWzazK/UqL+YtN4KDHwm1BQZH+aUA7cx4vMeYeGJStjpjp
	 5aCOc4XJVVY8sicGtGmgLHHxcfCVNEXWhHc9udKX90ryEoCbG0yjz3h8tHPm7EuRP1HLu
	 MnQ/IHsNJX/4ecI/y9DZF9yCdtyWw7FEAm8ps8qoM4NgW1CvNJmBupLh62M5ZkwGNMC3P
	 oJiDDyikdDNE+rydEdHVmtE8BwOZVFZVPqTD+/GqDEZybhOL/OhiZoF5WaJJQo6YjTv2f
	 6HHpAeS/esJSdrKMvd0N2HRPz2hkqIG1IO4sSmSp5DZ8NSEh72w95/xOPyN2UFvU4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FUTN/G5m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1A3606A31D
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 15:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUTN/G5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F401F000D9;
	Thu, 17 Dec 2026 15:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520333;
	bh=g1N+XFi1Tw2ZbWriiFCW9OAtMbcjudMpuTkU2mPMq+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUTN/G5mmca+PDUGlS+WGfwiGTLx9VIdmiArI3XoXJHp6rPiLoIERmjGiB9eoy2x7
	 3FtU1NCTuvYzSP4VhrEln9W5aKlsX+VZDy4ax8dAA41/bjcSGyzRJUuq7iYOjFxzer
	 HYaalDq0ROK4Q5g9AI/b/JCaKaVx/8QcxOUSwl+/9S3UGUVcptIfGd8CktA+ztjOR5
	 Z8C88EaK1pzMRtcPkVLdrSxq67DWozkzT7jeD/vG9s8r157HZdJXKILKfw4+sREMHz
	 1qF6kxZPUqqnukUCP3xstJjrMw6ZioLGwGMx3cRjplRHwfROk+LkC/xkldeyJwGCph
	 2K75CzUntC0/Q==
Message-ID: <sashiko-outbox-275527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: fix bio sector and length for unaligned
 synchronous attribute writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217145211.213495-1-holyting07@gmail.com>
References: <20261217113513.568-1-holyting07@gmail.com>
 <20261217145211.213495-1-holyting07@gmail.com>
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
Date: Thu, 17 Dec 2026 15:12:13 +0000

> ntfs_inode_attr_pwrite() can write an attribute range synchronously.
> ntfs_ib_write() uses this for directory index (INDX) blocks when
> icx->sync_write is set, which ntfs_icx_ib_sync_write() does when
> ntfs_inode_sync_filename() updates the parent directory entry during
> inode writeback.  ntfs_inode_attr_pwrite() also forces a synchronous
> write for attribute inodes whose base inode has no link left.
>=20
> The synchronous path builds the bio from the start of the folio and
> ignores the offset of the data inside it:
>=20
>  - the VCN is taken from folio->index, and lcn_folio_off is only set
>    when the cluster is larger than a page, so the bio is aimed at the
>    cluster holding the start of the folio instead of the one holding
>    the data;
>  - the bio length is min(run bytes, folio_size(folio)) while the data
> [ ... ]
>=20
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-4-8
> Signed-off-by: Kyungjae Lee <holyting07@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145211.2134=
95-1-holyting07@gmail.com?part=3D1
