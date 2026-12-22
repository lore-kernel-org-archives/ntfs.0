Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945882;
	b=D1r8FWx+wwJqNlG5nldbzXHZ8C/yMswWSM39OxSTQMgEZQbZmvP5n5Ty7Nhf8r9yLpyN
	 SEzCbDuBCmEsxgza4guS0yvIs+xeX+sm4Tj1ed3KZgiVjcYK3Ks+F9DtxLoJD9ff1GYnV
	 j+BwwYgVNlAdAJpHYq0XFXpZulh3FwzbFU2ossbn5zExtax1e/2fiF8716IcgzlI27wAa
	 gW28obAgTvDLZYzhBVDId7cgBab49EnYUbE7JyL/EwVCGA3Q/oWmYbox87S1Q9o+BLpnr
	 EHNK4vMeMY2zsy9MY9jKV/MTCui/5JoQua1YvmEXHFZsU2JyBNSMGNOB0dibtOPOZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iezBZTiyfZ+v1IIviTK9i/RnuIh1+++jLwFLF9AygMU=;
	b=n/R8Rk/Gm5i98ZBhJott0VTMVEZkkSPFA4w4IDlLOE7zIMIgyd1w9vK7KxIDhS0iSmuK
	 NAGEXpCPwmXfl9ViIrvSuI+/XZL4wuJS+TfKrlBXVdR5KBEqBwGdewYvmQym/XpptlACh
	 7nFKkdfaIcp5uVqMGoR/D0SM8rGITYASc2l3cdjdcTDzOzT/vsO8nNDwtBeznj0pWcpXU
	 KYfB18LXyT1ll959tLpgh4UUOuNscUM4Pv+mUFRXCyRzBfi3xzbMsPacqpfgQs2jOTiZn
	 gtC94LJLlm2tU6rLthx869vjx2K5eEKl1yKR/3HRskDCRMx5L6VPkK7oDr902w3VQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZYQ60dG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B63606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZYQ60dG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66C671F000DA;
	Tue, 22 Dec 2026 13:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945882;
	bh=iezBZTiyfZ+v1IIviTK9i/RnuIh1+++jLwFLF9AygMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZYQ60dGi2Wn4Z8GhIhXyEV+woYe7XB79FVqbWThkaiSYsnMELM1RTYqVF6XAGFSb
	 gsOVDAB3am0oSloX+O3v7Gh8e2Wm2T50V+u+Vg/U3qc6nTgMuNiR/kE9TBfZGxyUMW
	 rIkao5cfLaEHTPkuKOT+APzknBrIeqFuEXz1uUrPC5IcG2lQDX/ncMisVoaE7fD75v
	 qSs+lmj30gAN0zsyoIhZDJGgbt1gib0FMGagyhHud9UAbkFgUgvpKhkaI0K4JrRQ3P
	 t139tXw/Y7MKTaEcf5e1QdUYLKceHnhkiLuYNnAoqrGsHxrDrLJul8zOmXHs0BxCBU
	 OOBN/QpiUv0kw==
Message-ID: <sashiko-outbox-284383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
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
Date: Tue, 22 Dec 2026 13:24:42 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-4, 7, and 8: no issues found.
- Patch 5 ("ntfs: do not hold mrec_lock while readdir copies nam..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("ntfs: return an error from readdir when the index ca..."): 1
  potential issue (1 Medium)
- Patch 9 ("ntfs: stop readdir in an index that is not a tree"): 4
  potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 5, 6, and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v6-0-47e4585bdaf1@proton.me
