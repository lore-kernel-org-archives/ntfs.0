Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738327;
	b=dnUP/avh+2rOUXG9y63SneivHPBpwP7M2BB4xYXxktRdxk7TfZgSvZVxaPSuSTrWVZPd
	 Lu+/04DfPjLKxBgYj6BwAr0NXk4eZWZEE8meIrkXtODtH3d3g4eGsBJ5NyZLECUGy+VFK
	 FkbDHEhI7+5iulZ+Rwy8b0eVibw8oXGmLRIaG0RzC2YXD3N1Ec3WTKoW892Lpm00qXHPJ
	 kMIxGs9yDajNXkbKiN1s5gI1ASRNv6DMIEGNX5YCtCUzusV+zb8GB6gH6JltdFyz/q4Js
	 uWcYMZ5gC1am+Z7U+8bks+VWI1eVy4IKf/4ZkEbR7wbFytYJQhyLwwyIPfeiu302kCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F+plQr0hhBMAgdSUUUZ/OYMADo8x8x4BMWf/YXlrWDs=;
	b=kkr8j2ZQd/RehRXiRRY7RV7b1sjcIOZd1wQbFU3UfnQT0/Gm2IvQQjMjMKAozBqKhm+w
	 3mE/Hzn7clu/pwaXVSV6fm+6mzGrmF2UuOJeJQRpyc8QOzZ99ZNnSF4SQ0pijAvZiwLu2
	 8+LRwGUXosq9aL0HrdcGDUzG03BShWUISbIFb1H8TKLoKW7mzliIod3PGY7F3UdLCGEJ8
	 4BrVFV9e3wXnObvlvYmfMpnin67tKcQjRrZp5XxLdcMdc1pyper9P531z/muurCsD95gV
	 RZDPT0FL/hngLhhHmQ735X/i9Xeg5yLD6dbBZ5Z4AXoh9KftOUfupBpfBhwQFoMFJ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN+A3XXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE51606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 17:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN+A3XXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941701F000CA;
	Thu, 31 Dec 2026 17:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798738326;
	bh=F+plQr0hhBMAgdSUUUZ/OYMADo8x8x4BMWf/YXlrWDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aN+A3XXgKku6K6J8VraPv/Uoyygbb90kyGfzvTBj0hX+mD4ZUf1+wzfPHFTMTALOy
	 v/3Ge+J/6QXi3xT+JpRUE0a9At5Qx8jXkEjmFxz/C8IQtUVeCTJrBrDDAZ12bSoznk
	 oxob0u/4RM+jokZ43bj6vpzx/SpMGwofjmRsAonS8FeoRKd3uCL6yF2QQ1KCTIiZVE
	 vGevD29QJ9dnl7vp3aPgwmt/uUv2RQQNydmUycW2mnsjGcZqgO+wQQD7yJyW7jPCzj
	 76MThRkkUGMhGpKgMocqBAxNI/L5rkEcsIhBiiNtAkLBONuJAG3UZfQrD1xbIspAM8
	 UNBceqQ2VKYsw==
Message-ID: <sashiko-outbox-294128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 11/16] ntfs: refuse a store through a mapping of a
 compressed file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-11-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-11-42fb848c3f49@proton.me>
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
Date: Thu, 31 Dec 2026 17:32:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: Fixes trailer cites 495e90fa3348 instead of fc053f05ca28
--

commit d6caa40656797533e9a9f15e22abb85618c36e36
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> ntfs: refuse a store through a mapping of a compressed file
>
> ntfs does not support mmap() of compressed files. However, an empty file
> can be mapped first and marked compressed with the system.ntfs_attrib
> xattr afterwards. A store through that mapping then dirties a page
> of a compressed file. Writeback writes the page as it is over
> the compressed data, and the block cannot be read any more.
>
> Refuse the write fault. The file is empty when it becomes compressed,
> so no page can be mapped writable before that. A write that raises
> the size takes the invalidate lock, so a fault that finds the new size
> under that lock also finds the flag.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
Should the Fixes tag cite fc053f05ca28 ("ntfs: add reparse and ea
operations") instead of 495e90fa3348 ("ntfs: update attrib operations")?

495e90fa3348 ("ntfs: update attrib operations") did not add
ntfs_filemap_page_mkwrite() or the system.ntfs_attrib xattr path.  Marking
an empty file compressed via ntfs_setxattr() -> ntfs_new_attr_flags() was
introduced in fc053f05ca28 ("ntfs: add reparse and ea operations"):

  Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ntfs-co=
mpress-fix-v9-0-42fb848c3f49@proton.me?part=3D11
