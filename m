Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738821;
	b=dHV1Sl3P0TWNOieSK+/6b9+PrdrXYj7pV7rfUwJcX7jpeDipFjKGw7/uqkzBu8byOWnI
	 DXYEbJehZdyvDbgMXI62mjW9CLaCqNC3WBN2aydHCGMJxqRdU2GpREcDJn1U+kF4dwbQ3
	 THXmHyBzN4l3goOdG6elcxkw+v37RIPbxV4ZeNm2pGtxMUGRrDt8MjL5dnkwno2zUl80X
	 Y3ViJrHBZL+gXJVsdHz25mDLm9qWhrEaNAXVM65+ZhfQAC5WOtQIWWikU4olsCefizM9q
	 chyHbPXdP9wEBShgSd1lxV7xeoQG1fX7mL0xgmmcK6S7PVsLKrmfS3f7CSjRg7T24dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738821;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xPGSqMdmwyaEE0KrsB40gOdk675cU+lVDaK8XRaP1S4=;
	b=DWktGGnBd8VBF/H/3PYfCuTLOCklLmm1fzzXtfCJC3oMEdtcDxHYcZB7R6tbIPXp9ELO
	 mx0iNqnXe4oVJe8MIfoeV1tVTh9Y6rodSu+WFEdUUm21tu4axnu7G6bP2JYOP32qlt40b
	 gFD8zmaE0f+1wac56WslrC8VnWFFWaCUDNRuJOVN/y/lEoe2qwKzGjYzPV4CV/PNpm0zX
	 28HiZK+uYdFNkTlDjK9Y+yRmcMMwzdpeGUxAHC+adr1dxpHmCxm5cMbIblenm+0yMRaDF
	 FmoBObr0++XREdO0zn3yDMmmXy7vdbt5DUWWTuz5YGIP5scDEwX1khZX5Fle+ggicOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBVSOH2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11482606A683
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 17:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBVSOH2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B981F000C4;
	Thu, 31 Dec 2026 17:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738820;
	bh=xPGSqMdmwyaEE0KrsB40gOdk675cU+lVDaK8XRaP1S4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bBVSOH2zRn9NByGEhgZ42tbXQ/T1jAbjTgms7ulFvJKKUVszwYHlTwglyVmQ+2d8h
	 bKhcDiaKEdVIiX7WSeKkfZcJ18CkgGhhQrLOSuYeITmSLz2rjxIZFO6iSx/8CrD/WZ
	 o5qzs7KweIZ5+RDcMaXABihZ7yOI5JB1wPr+VT+4RQ00nxx9UK1Xrqe4br/IFID4Yg
	 y+izGsjPSE4VoUg8QRFrSzDBH6ZYfX/x2TcOzKjJXcCsJtl/SoRR4SDVUhLFIilhOk
	 w4WUjw5XP3KHyfPn5EkIDTaC0b8jB6TLC/4vfFG/ROanjLD+oWwW+9K6F+eFg3nwQC
	 YfyKFgWXSAmMQ==
Message-ID: <sashiko-outbox-294141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/16] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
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
Date: Thu, 31 Dec 2026 17:40:20 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1-3, 5-10, 13, 15, and 16: no issues found.
- Patch 4 ("ntfs: reserve the clusters of a compression block be..."): 3
  potential issues (3 Medium)
- Patch 11 ("ntfs: refuse a store through a mapping of a compress..."):
  1 potential issue (1 Low)
- Patch 12 ("ntfs: do not write uninitialized pages after a short..."):
  2 potential issues (1 Critical, 1 Medium)
- Patch 14 ("ntfs: zero what a compressed write leaves before it"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 4, 11,
12, and 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ntfs-co=
mpress-fix-v9-0-42fb848c3f49@proton.me
