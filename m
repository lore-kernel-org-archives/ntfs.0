Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842691;
	b=hvXt31dGwPj7zcSZsa5dyLNgJ7Z0LvJjMS9yFgKA2r7UjUuO6YatWCftWH9t23WUFdnw
	 DUVcHyQOBjUcXTB7fQQypCIVQo5YHz5aWBSdX/V0AKDJfZi+3bOVbVANNGeAaBsHOyh10
	 IUXrMp3kr2Df7nl2ZEzUpv2tGMKsAXWPOYWugLMYnz7rODoPpsk3iQ811XZmLyk6jsiOZ
	 SK118kOtL9a7DzR9wHZFrVCJC3UgWaDeMu8nReNXZvornuiWISogdYAFbATD21tk71J9+
	 Tr2kt5X+dTiJ5t00y7ZGkFTPTSvhaY2hnaMZ1kzdN8pKhI/UeROrJjHkwO3lYkJdh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l82qJOrycZyCJmPJWQGjVLjPr7RB4z0RXY2rhRYgymU=;
	b=AxOz5YoAxxgDO/MOpkHD3Gmbx6z6a2vvvOtV38SBIZuujjnsV4Yli4NMVb8ypOkiLMxN
	 tWSGIqD/yaK1kriBSOVwkm3Jee4DChsBtsTQYuPeiHs6CHjWmK4w02W01INExSZDvgD3p
	 L/UVPWvdLIWemByZ5+jI5qrjOYdSTlA48X4O49o+L37MPgyEB6s8ykiHJKmw4q/kLNvVV
	 9hVasyG/XWTdGGrsduJrbHrEGlVBzDzDapXo0KgdClxJU0WvrjjeIN2cf1asXf2h/qGeX
	 YcVAQ/t9AAOahInMdMW/wJL/LDbINatIClj+7Q8+Z8utv3C+b3nqGz2LutSZmUv1l6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvunOTDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE01606A31A
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 18:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LvunOTDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73D191F00936;
	Wed,  9 Dec 2026 18:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842690;
	bh=l82qJOrycZyCJmPJWQGjVLjPr7RB4z0RXY2rhRYgymU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LvunOTDLnP4VDwwchRnjDZuPDsh4C/TqtsPsyJTs1Ez2WfBbPdPH9gBRJyum47Y+R
	 u3MNOOc7TPw5oN3E1fHuOM6g4HGKfyJsXf7o/LO6DVW35u56NNrBy+jiq2me0e4Is5
	 FJLzMonNyNpBO6yjcvEZAmrabMjSN0A83HOHi4MutkXnd9UGqJZ6h+GOijTXwPbqH2
	 YVMedNXOjNAuOyQkx7+fEZtRujhRaABga3KGQ/+Qpf9fQmR09cTNzIworvL1ObYN32
	 oEZxw49tTBQ0Mtp/WPjOaSR06/F9SYf+mWXaX1ez/nQM++/2OFK7lEIH/IzxRr/hlb
	 fTsGnG9YD8eqA==
Message-ID: <sashiko-outbox-259404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: keep metadata folio reads out of filesystem
 reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me>
References: <20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me>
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
Date: Wed, 09 Dec 2026 18:58:10 +0000

> From: Ernest Borowski <ernest.borowski.git@proton.me>
>=20
> ntfs_read_metadata_folio() allocates the page cache folio with the gfp
> mask of the mapping, which allows __GFP_FS, and ->read_folio() allocates
> its bio the same way. Callers hold an inode's mrec_lock across the read,
> for example __ntfs_write_inode() through map_mft_record(). Reclaim from
> such an allocation can evict an unused inode, and when that inode's mft
> record is still dirty after a failed write, ntfs_evict_big_inode()
> commits it and takes its mrec_lock inside reclaim. The lock is then
> taken both inside reclaim and around an allocation that can enter
> reclaim, an order that lockdep reports as a possible deadlock.
>=20
> Run the whole read in a memalloc_nofs_save() scope, so that reclaim from
> its allocations does not enter the filesystem.
>=20
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-ntfs-metad=
ata-folio-nofs-v1-1-999c43d64dc7@proton.me?part=3D1
