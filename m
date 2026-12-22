Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959343;
	b=4bvfBZYHfn/1wNfW+bnBXZ+eEZ3xF+uC5noQ+xOcMLMINTTZFFr6nABGS6X+/fzlsHIU
	 tIaxVIxC+wkyZlIx219/BooJffHJlg3BlCyXM9pR5z0+s4Uonkj9XWBlzuOaEP5g7py9c
	 RDrBZkO3prSaANJiVt1XEGp8bp6hR3V/mPRp6tNAeuNxgCtCQ7AI0xoWV0E4hqAQRTRph
	 OislyTXg+53qcu6ODVVS08M30lwDpMUjoKa6Q7wToEM7T758Arm517CrHLOiPouIdHDby
	 XdomVjICBmR5faz8z/kLApb3p4CaY+UcF78hZVspDTJs+u5h9ogHVQ0NTiSSl9D0eiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YqQML8PZNWJk3/+/Y7s4Gjsb1a8SpLT1lHeoy9B0qSk=;
	b=TaJINi7OR0jXjfwXr41OFNmBVZzxOSwBaHl3ZR8XVexYlX7LpQlCz7JqO/SyJ9FVOtuL
	 TpRTsI3rMMNhh9xADunlXLdKamtLsRb2BpqqpKPgICLF3D/kTjfcNO6NiHFYlUgsGIwJr
	 k7H6H/THKNt+1NQss2P0wfWoVeiahtzMPv4oIpSCSlzFNZKEPDlK+LUZ8hzMsfBL1e+xl
	 GuI7W4T9OJEBG8Eh7sRr0y9d3bOk6KmmQsNvPEyf5jaHnG3IAE3ZxfH9W2xM1JbolMVeI
	 3HM+nxjzIZEnNBnZOV+eHaiuYj0wZadGRg3EWpCSNa8YAKilXNJvIjzW7/kC5tuCH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgM4RXUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA6A606A337
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgM4RXUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E5D1F000DA;
	Tue, 22 Dec 2026 17:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959343;
	bh=YqQML8PZNWJk3/+/Y7s4Gjsb1a8SpLT1lHeoy9B0qSk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IgM4RXUUvPb4oGzky3PFSkLLs5rXjyTXfg9jq5ApjLBwez5VkxBKx+FgATVBKHFLO
	 GGexu788gbLTzKpgsZLt5OCMtaM/4YG0pFsIhV/xcE4GXiPduqPnatETGp6NgCYte/
	 l6mhZZD8dF72WmBZHrSD1eS67G+vE1rGlJPcX2NIFuPVRqEB5vC8JLKjHuIpS2n24H
	 1/hgY8EefF1Xzu+w7Rt5mUQL/+IPhiE19Tj55gXl5psfu0jjp/LZ4OkaRz45aSnhmQ
	 SEQ0WA5FexMY3MDTleEVIpY68F4YK9o1ydNTIWvdnNXELoMZjHwm9VjBpVwqI+VsX1
	 0qJpvEsn7baow==
Message-ID: <sashiko-outbox-284682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/16] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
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
Date: Tue, 22 Dec 2026 17:09:02 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 2, 4-11, 13, and 15: no issues found.
- Patch 3 ("ntfs: reserve the clusters of a compression block be..."): 3
  potential issues (3 Medium)
- Patch 12 ("ntfs: do not write uninitialized pages after a short..."):
  2 potential issues (1 Critical, 1 Medium)
- Patch 14 ("ntfs: zero what a compressed write leaves before it"): 2
  potential issues (1 Medium, 1 Low)
- Patch 16 ("ntfs: keep $INDEX_ROOT resident whatever $AttrDef says"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3, 12,
14, and 16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v8-0-5d8186590318@proton.me
