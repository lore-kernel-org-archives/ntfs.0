Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440720;
	b=qc4jN9TcILinBoSbHIgn6gB02x89E9V3ZJ0ltDQ4RAkwcpcj/DpFX3amk1hZceSemps9
	 I1+6EmVwZoRiUIwYeA0YFTWZnt58MUl6RKlmvUdk0x29Up6a1GjPEOB3fxxL3Z8cy5gYj
	 Rov7L9RfzKCKA8Y++5e7O/Ev+fLymUM1IChwXDP286ql68I7O1jYtA21PhCULOaCqUYCJ
	 iIdeU7nCddfM2IIoy8Ed53XMupWPUSLQ1R5/TUdoqeV64Y2lwiyfYOnKqErET875oyEEu
	 FTI/jz2v5Ol8Dw0CYYCXhox+3vVKWuU4751mx0hZedh53/axQdwpEc/UbxfzKB6+jFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pygxMlGX2wuJ3cKx68kytz3va5fpn2rA5IFGqbnKerk=;
	b=xEDPII95DMfFllrFcyRgyjj7SYmbdYvbHofOI6+QF/3Rmd9b7yy5KhX3YAkOHd1sh9pb
	 NKWzGbUL71ERqdmHb3KmRSJrjKxIaKW4/Em5vjP7JRFThkKFhWOe4SXJUkCGrCJPsneNQ
	 7OYqPtRimHUFnqwAtmzQxmHjn4KLMcQ4mdjjafEivbjv6+mCavmwBT9duKUupuFAQJuJA
	 uERqSbQneNg3gZ3UYvLiJPCglr7vqikbFrSg3UMtaNcrSCdv4p73dLhs3yhe7dzjvBzhl
	 8i4ln64EWeQp3dB/FRzwKnrqrl+gUvAFPjSrXqJ2H9/yiuLdJaUf1Ril7GUi2LjKArg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l00s8ZdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C4E606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 06:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l00s8ZdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E9A1F000D9;
	Mon, 28 Dec 2026 06:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440719;
	bh=pygxMlGX2wuJ3cKx68kytz3va5fpn2rA5IFGqbnKerk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l00s8ZdSgn5ujCrISe3PZjWHx9Qs5AF502w6AFzL5AOW2GEegxbO+/94sCD00/bF7
	 kAzsYAR+13kwi2To77dl1jW+x5Vl7WYlCInjEMAd0BHu4iqk+jwU+Dzi/H32xzLEEv
	 iS9YJYxORXMl/pCIHc/FLzcG+BwpTjZh7//GAUCqG1KhAXKunzitMU7SOk7YLCg8ke
	 DmfjhJJ1pJ4fPzldZ3ydwqqnvFz+169jmakZiP7m6CvcO7z6Ex4bEoqB76LJq6hFjs
	 UhvIv68kGft1d011Mc9xJZzSfsnFGeLjiXWUKYSvN6xI+v6i1TS9piODQW7Lx61iz0
	 p6N/sT/r+wdLg==
Message-ID: <sashiko-outbox-290079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ntfs: install runlist arrays through a helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261228063728.482560-2-zenghongling@kylinos.cn>
References: <20261228063728.482560-1-zenghongling@kylinos.cn>
 <20261228063728.482560-2-zenghongling@kylinos.cn>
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
Date: Mon, 28 Dec 2026 06:51:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_runlist_install() write-lock contract violated by
  live callers
--

commit ddabb2c0fe6573b03ed802244a6a4db24df23c75
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: install runlist arrays through a helper

This patch introduces ntfs_runlist_install() and routes direct assignments
to runlist.rl through it across the ntfs driver.

> diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
> index 2399f4b085326..83394f89ec741 100644
> --- a/fs/ntfs/runlist.c
> +++ b/fs/ntfs/runlist.c
> @@ -20,6 +20,16 @@
>  #include "ntfs.h"
>  #include "attrib.h"
> =20
> +/*
> + * The caller must hold the write lock of @runlist, except at the sites
> + * that initialize or clear the inode.  Every replacement of a runlist
> + * array goes through here.
> + */
> +void ntfs_runlist_install(struct runlist *runlist, struct runlist_elemen=
t *rl)
> +{
> +	runlist->rl =3D rl;
> +}
> +
>  /*
>   * ntfs_rl_mm - runlist memmove
>   * @base: base runlist array

[Severity: Medium]
Do all live-inode callers of ntfs_runlist_install() actually hold the write
lock of runlist?

__ntfs_attr_make_non_resident() calls ntfs_runlist_install(&ni->runlist,
NULL) on its err_out path without holding ni->runlist.lock, and
ntfs_non_resident_attr_collapse_range() calls ntfs_attr_make_resident()
after dropping ni->runlist.lock.

In this patch, ntfs_attr_map_whole_runlist() (e.g. from
ntfs_attrlist_repack()) and ntfs_map_runlist_nolock() (under down_read()
from ntfs_attr_fallocate()) also call ntfs_runlist_install() without the
write lock.

Follow-up commit "ntfs: don't reuse a cached writeback mapping after a
runlist change" relies on this write-lock contract to increment a
non-atomic counter inside ntfs_runlist_install().

Even though that commit moves the two decode sites to
ntfs_runlist_install_mapped(), the __ntfs_attr_make_non_resident() error
path and the collapse-range path still call ntfs_runlist_install()
unlocked, causing data races on the counter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228063728.4825=
60-1-zenghongling@kylinos.cn?part=3D1
