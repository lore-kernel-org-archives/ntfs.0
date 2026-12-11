Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950495;
	b=W6hbrPh+An/Q5xIlIiE81dYLF8uqmTzC+sMqzS76sEwvH5wIkbhzbtLa9Aw5d0Dlj3oI
	 OpNLxVhLpDSTIa94bEuQFJV6qKUf/NK3EOCGh/VRN8v3n3KZ+K8kqkq76FBWNrsOHbTSN
	 B8ZNhc3egd+OxTDX72FXq5xzy0QpP57pHtamLqkpm4zIFoRd4rdZq5CWqK0TVVcqsh88f
	 C9nhBr0p5rM0nuFY0m+X/juefhMJuTrtfqzBRZhTsKmg1jpN5kvcsRN8rlbZTkatUWCFQ
	 5WBxfz5IRtgNqYVDXw4GPDv1Cs2woYKp/R2YPyWlTAxoOya+Rtu/di2v/cPB/zzNu9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mrqJ6PHXTMsfgRAl3BT80M26AFeGrebeznUBnz0kL4=;
	b=0pQv8TCexJTanUY00Tqrds/O/2tKmXTvYZIuvhV1WgKTak0FXc+ameREDKkJEpftGBOh
	 8vJA8D6Cmolcucl8UjkTjAiR6q3GiWj2UIZtPmhlNqmmYYCYCyWXeLy4dcJqyY1IxT/+n
	 K0JOBhRAY9taKkG9ibx3AhDk38z5GxeSXXoQxwcNuETnjQrYLHrlSvMu87Zbv1S3BKFtm
	 xI1tYwc+doRa7bTPn7/ZuksxidHo+n1HsMzatF5vkcwlejIFiPInmX9LcJRGzyRxvQp8b
	 Pnfgum1OmwJzWla/qo/G7mfrjYPrMrgEiVqCs9wymj3UtJo8ubt4wJCUJt8pEcO2/GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H28GYa+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7512606A31D
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H28GYa+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1611F0092B;
	Fri, 11 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950494;
	bh=/mrqJ6PHXTMsfgRAl3BT80M26AFeGrebeznUBnz0kL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H28GYa+7ejmLgNXLZqjEOUprvKOPFroedulyXW/ZsQVy1iRFtOrTFuAmD4iVLlNuY
	 QMPCX5jgHa1gcebRYAyeVxI908G0TsPY66nrxdK8z86KkwAuC3o15dxH4hbR7Z7U+q
	 zyrH+v8sakxcFv0PFE3ql+utAT8Lc8a9XIo/LvYgn/eagBWQm2l1Y8JOrd3jKQG5Vq
	 Xd6YVPuhIszaaofTy83qQRT/boes1dm3YCvOSBcDJ8Su6Lft94+g+/nm309IdWA2ZN
	 JED7qt/ytux1KL8nQiR2pO1vg+ybvm+zSWsj8PCIFIU25F3T7xYDljqGFPZ5FpphS8
	 QTY4L1mCZ+JuA==
Message-ID: <sashiko-outbox-262274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: reject invalid compression units in attribute
 inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-sparse-cu-fix-v1-1-67ffcc84a73b@proton.me>
References: <20261211-b4-ntfs-sparse-cu-fix-v1-1-67ffcc84a73b@proton.me>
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
Date: Fri, 11 Dec 2026 00:54:54 +0000

> From: Ernest Borowski <ernest.borowski.git@proton.me>
>=20
> ntfs_read_locked_inode() accepts only 0, the volume's sparse unit
> or the standard compression unit (4) as the compression unit
> of a sparse, uncompressed unnamed $DATA attribute.
> ntfs_read_locked_attr_inode(), which sets up named streams and the other
> attribute inodes, does not check the value of a sparse attribute at all
> before using it as a shift count:
>=20
> 	ni->itype.compressed.block_size =3D 1U <<
> 			(a->data.non_resident.compression_unit +
> 			 vol->cluster_size_bits);
> 	...
> 	ni->itype.compressed.block_clusters =3D 1U <<
> 			a->data.non_resident.compression_unit;
> [ ... ]
>=20
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org # 7.3.x: 87a548005f7a: ntfs: accept standard s=
parse compression unit
> Cc: stable@vger.kernel.org # 7.3.x
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-sp=
arse-cu-fix-v1-1-67ffcc84a73b@proton.me?part=3D1
