Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757440;
	b=Y8l3FF/S2CuriRg22tINyrJ4W+VUBLo0dhcP9X7O+cfxhvXO0JB/8V7M9RQgWSMfsZg+
	 eTv7hx7pKZRRfcmU3L0CyEG29i7REB7D8u8AlIgAiLUWxnMTbkbun3m5ZRhRKqYe6KMAR
	 T81FjwnI89QAqvrXytKemkmrXIYCqXsmeD0E9RSiZNul4yw1o21AgezRxhD0tP1X1wtVr
	 cSJNBwDuhAfQmU1c5sPbRmW914HUv02f4XaDqC6e6nP86o/9WZAXW064J/Jz5Kifzvwfr
	 7iA7eX8jkeAEJh9yIYiCCx26QknBoli8IL8zwfAp0TwM5a8PLUXmFNVZ0ene783Dgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JgXtx7BPvv3HtlOKqJOhX1DHdyVRt2Lftbzu8AI8by0=;
	b=Wwwb31IwLsaYLHX0BV0dHktW6818sGQN2BvrtkGt662kOk8fNwz33Ad6XYLMx1xYP7uM
	 1BQeRbov57O+HdzHqsc8SH5Cl/DzV4YPnrc2mOn8wXvG58QXPtuWKrKk3IFg64K3wRXyY
	 Rhy8b0TQ+K7iIL2ohNQKPFEXzxk8cfhEOPxT4LeaOMV9MBZTYpOTYvYz9Hizrpoip2S7l
	 T7NjY+aYHcV7R7fu49x0Z9siWqsGAA7MS1CgxO4G5xnXl8nut8plFGjZbh0B9ZfntHkuO
	 sGcE/3KR1ONJmjnh+GpFn1/dnEb76v5bNxEnVg2Z2xqVm02kREDhkND2fNy0AXtzkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ntn9w/sH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AAE606A32D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 19:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ntn9w/sH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8942E1F0092B;
	Tue,  8 Dec 2026 19:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757440;
	bh=JgXtx7BPvv3HtlOKqJOhX1DHdyVRt2Lftbzu8AI8by0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ntn9w/sHT7S0ewlKb9v9kyEw1mq0lKCB7fvImrU2Kj80FTYUYTc02nifZFUIbgKFW
	 LrtudrFNoSJBSOLJxIBneEk2eqJ3FvWj+wu5VnMC9N6jNIKx526jY6gjcrRJppI7zh
	 1+CwnRF9kqd48LuKC4sLzUdgvA2Uj+oaaL8ULLAEkLWMoQFIMrKMC68x8uuul9hc/t
	 1/cX2j3yMKJgRE0p9SsENoa5CAZBr2GsKEy6j/APlZPw4ooL8YJFYxkVo/3S9WtoS1
	 8H0j0kMut+mIeDx+zOReNsTlwJuQ7mJmpc+xebv0TZSOPAjhuU6F/hRKqeiRVJqxWg
	 2fqnjC37CBZdQ==
Message-ID: <sashiko-outbox-257306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 01/17] iomap: punch out a run of clean blocks in one
 call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-1-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
 <20261208-b4-ntfs-delalloc-fixes-v7-1-10746df5a0fa@proton.me>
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
Date: Tue, 08 Dec 2026 19:17:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iomap: missing Fixes trailer for commit 4ce02c679722
--

commit d51dadca6fd56b23daa6e86c363a41b7ea5cf11d
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> iomap: punch out a run of clean blocks in one call
>
> iomap_write_delalloc_ifs_punch() calls ->punch() once for every clean
> block of a dirty folio. A file system that reserves delayed allocation
> space in units larger than a block can release a unit only when one call
> covers it whole. ntfs reserves whole clusters and uses 512 byte blocks,
> so with 1 KiB clusters a buffered write into a hole that fails after
> zeroing the first cluster of a 4 KiB folio leaves the other three
> clusters of that folio reserved, and writeback later allocates them.
>
> Pass each range of contiguous clean blocks to ->punch() in one call.
> The clean blocks at the start of a dirty folio join the range that ends
> there, and the clean blocks at the end of the part of the folio being
> scanned are left to the next punch, which also covers what follows
> them: the next folio, the gap to the next cached data, or the range past
> the end of the scan. Otherwise a clean 1 KiB cluster that straddles
> the end of the scan, which stops at the block that holds EOF, still goes
> to ->punch() in two parts and stays reserved. The blocks left over
> are punched after their folio is unlocked, as the range past the end
> of the scan always was. XFS and ext4 punch any range they are given,
> so for them this only means fewer calls.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
This fixes the per-block delalloc punching introduced in
iomap_write_delalloc_ifs_punch() and is tagged for stable.  Should this
include:

  Fixes: 4ce02c679722 ("iomap: Add per-block dirty state tracking to improv=
e performance")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v7-0-10746df5a0fa@proton.me?part=3D1
