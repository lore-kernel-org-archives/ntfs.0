Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940850;
	b=tiVraOdVYPlaJFcR0UZE95UmTrsSI0fBgjSb1MDCI4xhSVEGpMAScRMynLS9233odQYv
	 TmFsRfuEy4CEF68j7sRjtf6HipS8vltHBlL4EjKeBSucGIa8BzVBoqk9ydlTSfiqpRgoD
	 P+ovEuYfgjOh7VD7PCtz/A1ZU8nxrBfO4FMXDEBsAzsTHFPDanaWq+7q8TprBlxhp8RVZ
	 D7NyLLO+5Gvd3y3DdXme/dd4vYN6WTMNMsvLZHun8QM8HoqWLSReFdZ2G2E/Mlx6vw4xR
	 VcpnnAMCtvsgFs/hOl9eSo1FziuEWx6iKWJhBvf9LgRFS44CebvEAJ1i+JAwyehYZFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CCDfzJlVrLImMx2eYOzU6A6WCGIR97Ke3l+G1hdcc9k=;
	b=5VDOJB7TUdo4mEJvgIcowrEr4ceFwk/7c6fDPKP0rV3P9ajIbfmqvvwqKr1UFdDyR97G
	 nH4HA/OtFtUa1MkXGxMRQgJ+VXvq4S3QYCDeqoX/BtNWEcwilvu6MnptkiYCyrgttLC4Z
	 /2pa1DPP/Un5BIDI1Cockx4bJhSo4hJp2Y38d/6Xlkc74AOUuq2k1bmqfVK0KzMCWKJIz
	 d+yrRxwkWbroLYEPnh4AAPi6BLPPzLB5Blql79XxmbeHVbcB6dy91NcDcTiwBZUVqTSyg
	 8VZkCC+dOG46Mrc9NI0ruN9gDO4OKmBgO9b19w1R8qYtiuKtEzMjT5fnMyx81D63W/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zq13zUoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66140606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zq13zUoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304521F000DA;
	Tue, 22 Dec 2026 12:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940850;
	bh=CCDfzJlVrLImMx2eYOzU6A6WCGIR97Ke3l+G1hdcc9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zq13zUoyUKdwCw7fy4u9YtV7Z0IriGTKFXNquGRro8TRiHKFL/9Yy/OOo5C/M5gzE
	 ZVMSzMpgFJsVjzKs2GAyAfmUIul7WdInvFiuMgPNWxJYLKk6w0Zu8AjC8ahYCi3Yw2
	 qD3WMhihrwuEPavKbsvi/2xZlFkbV9tjkrZJFdw7q08iqUjziV5sRotVUoVd4XjkSt
	 A0oErIo4xoEJlCaVqFQnm3GlVQuJOF9v783+Q8TzyMLVaJfiNyycI6zqTP1f5op+uy
	 oV+AO2wc+8xCwV0wgsYMa1REJedJaj/c5holYxG/mGMANYOUq3yAJNv3N2jOwz/CEa
	 0iLDWCH4FwDig==
Message-ID: <sashiko-outbox-284236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: map all extents if the first one has a single
 cluster
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222114623.154272-1-rich.varone271@gmail.com>
References: <20261222114623.154272-1-rich.varone271@gmail.com>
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
Date: Tue, 22 Dec 2026 12:00:49 +0000

> truncate() to a smaller size can replace data that the file should keep
> with zeros, although it returns success. This happens if the first extent
> of the file covers exactly one cluster, more extents follow, and the
> runlist is not in memory yet, for example after a mount. Extending such a
> file fails with EIO, and a write() to its second cluster with ERANGE.
>=20
> Such a file is valid: when its MFT record is full, its mapping pairs
> continue in other MFT records. ntfs3 made 14 of them in a test with 140
> files that got hard links and then grew by one cluster at a time.
>=20
> ntfs_mapping_pairs_decompress() ends the runlist of the first extent with
> an LCN_RL_NOT_MAPPED element if more extents follow, but only if
> highest_vcn is not zero. It takes zero as "there is a single extent", but
> zero is also the highest_vcn of a first extent with one cluster. The
> runlist then ends with LCN_ENOENT after that cluster, so
> [ ... ]
> Ernest Borowski pointed out the two cases with a wrong length.
>=20
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222114623.1542=
72-1-rich.varone271@gmail.com?part=3D1
