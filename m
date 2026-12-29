Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527471;
	b=0ygKNpA2QggHk9DZaCHp6n7JG/8IZazfCDRL2swpJYbbaYYLls/8acbfFcCR34KYGG2s
	 YteR6wQZdco9Zy36xOgE3BgyJxWRsPoNscLv3G8Lt4PCrg7b87RqOYkiXO+PjTw1IlRhO
	 hqQt2VBdkEmf7FyspNfk2rSsrWm6JRN+dV/mhSgcv7mj8AYFopGtWnLR1xhWRMTSk5UcG
	 ZyfFBWgmh2RP+NSO673cb3YWEEsLPhj7DcK+1K8Kgvt/mNmPBOvDnozfI5+bsgxhFCcui
	 dvDTZCrfJbHb3ZLMYbnKrhCLHNOrNytHHQRCSRam7rhE+7/4TSZsKn5UZViOAyYl8Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4yjUeVCB5lssGf4vVu2A1yvO1ClTDdBWBWlo83jGcTU=;
	b=Ju+e3BUs2WKzKLUIeMHrf8adDq6FwCfWk5VYgFTfW6X1fZxQgCPz6tcj2YJ1fcIx3wR/
	 KKN3JBqRHzWdTdMnBGRpB+lQBACCo7LTL7NdsD0vHX1MtaG22R/HBQJ2kjLdKn2t4G0fv
	 aBNbC+NskM7EP/PIYwXmk3ABCKG4TVPGOhGi4QWBmKL4IlRiU5GqEFJLOCQ4FARQ8hPrR
	 HoTCfUVpvXvzVKyqRJN3QGUTFtRwVaptyJWf5kqnYAYcYOpkMD9D4ys2qwMHqGo+4ak3d
	 KGQq+nQ6rBeWU9zMtjd9GRSdGZPwJLZ8TmfQ97x5CfsHAn9u0RaZYxSJCxrG//4cvNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEU224u+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D2D606A330
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEU224u+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6F31F000DB;
	Tue, 29 Dec 2026 06:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527470;
	bh=4yjUeVCB5lssGf4vVu2A1yvO1ClTDdBWBWlo83jGcTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oEU224u+pcQKvJV8Q3SjGcxBQGFhescEHpbYASsHlwbNYczMplDU7mOO4VqeRrrtV
	 hC1pb5Lhja52CmV+3r/QudZGNVLwk+vYjYYcg3INTlV4rQSCpZs3JIJSHNHBkRtrbN
	 UHyW3lUTBMXAChWpmAwfR51O2If3yIYr4BS9kLaFsT3p2mFquJnBvetc0YcWwpCTxi
	 5dkv7nDKCS7P/IdBEJUpiPObEoklOqZJxwmnNw4njOyS9FjaejaSw1VJXSJ+HLm5R1
	 5/3ghZQlyXRQwURtvDJ6T/tEBPM99q/s/yJE9pxNW30Y/NpcEw5Pi0JUz2O835EBCn
	 OeRb7RtmG/X0Q==
Message-ID: <sashiko-outbox-291224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: free an inode's name only after it is unhashed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261229064602.2823059-1-wahidzk0091@gmail.com>
References: <20261229064602.2823059-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 06:57:50 +0000

> __ntfs_clear_inode() frees ni->name from ->evict_inode, while the inode
> is still hashed. A concurrent lookup of an attribute of the same base
> inode runs ntfs_test_inode() on it before it looks at I_FREEING, and
> compares the freed name:
>=20
>   BUG: KASAN: slab-use-after-free in ntfs_ucsncasecmp+0x188/0x1c0
>   Read of size 2 at addr ffff888005485c00 by task init/85
>   Call Trace:
>    ntfs_ucsncasecmp+0x188/0x1c0
>    ntfs_names_are_equal+0x68/0x140
>    ntfs_test_inode+0x410/0x530
>    find_inode+0x1b1/0x900
>    ilookup5_nowait+0x84/0xc0
>    ilookup5+0xa9/0x160
>    iget5_locked+0x33/0xa0
> [ ... ]
> ntfs_writepages() fix was also applied in those).
>=20
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229064602.2823=
059-1-wahidzk0091@gmail.com?part=3D1
