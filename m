Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837887;
	b=aUB6HPm47G7Ab6YRUA0vp7kOzunGE1Nv5qhqhjo5n0lZGp43K5mcJdhYfXSqYwsG84I/
	 QHcxfyGGFuHNPT04Fi+9YSNCpZzDVP4ILEAjr+v+H4jmo66eWF6EalMWGi+hOZO/m5cKU
	 g6zUJUKpsuLegpPMBvFYw3+Inzw6YWRywCPOx8qauaaMTeN/VXOXExMvkwdcizw3P1Nki
	 jY/1pqvSWW4VaqRzaYiCswXuCG8nldhqfFQnFicOm/37zAqeeDaTp6WtmrunCosQESjmb
	 +3sTpdkgNwQwZM7D15a9uMDPEmsbU9Rc/FYhQBJxtYPZIFjxtmPqe9jSksr4Ddyaj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2MArDzpAYc1QNg8LwKUVtDLhomcOUpGhmXZxwmX9fIQ=;
	b=RkD5Kk+hf+dVD1YGOqY0fRzCsWICADhIakvWahw0MqjM3rHmXYjHH9ht/k8JXtnS8x7P
	 ByEc2Xu4cOxjcEO9r6fgpPGBV3vgKwUnNaUOLuXJipJetRlDL9sWLXai/c6c/P0cyjAdZ
	 fUyi5b/v5SgsTSm2gPSfbnjDHw8h3AWV4/b+KBE09uRqK12OUhWTrXcsn34sU/wAMqy+b
	 ml1WQM/ByiDveiWMBOid6me8FXVqyUZsrMuCTNPH80fm9yKnQcP1S0BHaE4808oBT0vXH
	 r1KOcUocfPG2TVV8YHBCAjohWR0eO/ZCBMSeZd4OnsVhMx+Ys7z8gsZMZNljppfGW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgX8tlAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FFD606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgX8tlAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334D51F000D9;
	Mon, 21 Dec 2026 07:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837887;
	bh=2MArDzpAYc1QNg8LwKUVtDLhomcOUpGhmXZxwmX9fIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JgX8tlAv+kkvRqdK4g6/o1dj4z7ENp+vRPIIfGkIU2IkZOqF5DRQbrQyqKqWWCLpt
	 4kdwUZhD1YBYzwmRIFN4ErgYZ5dNsXXakdt7FlnqxpvdV5UrX7B1SzzmdUNo/p5ejC
	 UbegWYKwp6NRHzfm0D8mw6+NU7/zYzk5sXxdWUB49NkDHZ2tSmXSc6jIGIDrh0ZcBX
	 L7Fi37KipR/s1VYWhD0PH02e6yzGjQZfV4NMLK0M3eBL2eOtu3Jhv6HFhJAgGo9ccf
	 S6YRbfc5WJ9qDtVhRKqtY4rl1tcsPsEOv3hyYHdiUHW0q8ljFQDwoRO4T4Ak6QaIdy
	 p9Td7Q4qvO9yQ==
Message-ID: <sashiko-outbox-281094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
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
Date: Mon, 21 Dec 2026 07:24:46 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("ntfs: do not end readdir early when the next entry w..."): 1
  potential issue (1 Low)
- Patch 5 ("ntfs: do not hold mrec_lock while readdir copies nam..."): 5
  potential issues (1 High, 2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 4 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me
