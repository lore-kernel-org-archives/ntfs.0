Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437996;
	b=QrG+n+gYeDV4f1w43AVAmzeY829SyD7R9X4E9ZpCcqBSriixRyeFX5TPz5CpnK2rfW8y
	 Gch3VEFDP2ZvSys3Z1JCaABtB3TRDzdR17tbE2dlpqPNm5xiOR0VVWMmk+8BeIrgMkMG0
	 TL9R+P1krPkMl/FlaUickvVNUfs2j29/r+BAlhNJYfOScdjuvII5KsMWxbgWAXhbepsVH
	 0SeiLg/6r3mgUmJHiINZ6g5lPaG6URn83jueTBgxxdDkYMfyXHpJoBk9FSOzE9saQq76P
	 vOgSiy2jX7pMy0mbKkHu6msCs5pgEx2HqbNsZyuROkp4Okskd0/tYlQ0Ry6Op11sJJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I4yRJGnj/yBJ0P69ayotuDn7UhXPYW+Xt/VBSzPm/XU=;
	b=rNpVDOgL+8RYtqUV2zACaC7UFDIcb6bOYWOBNv5CI/cFlpZGDDCoi+dWHQL9IxReMvHK
	 rQXSkFqb0fl7yHfh5uLKLtXUOOrsoPViFWeZlff2wtXQ+ZZ5QKUK3PzbGUhkS9MA1Ut5r
	 CdDbxFYi3zqqv5cDfW1Q+FQ3aYe+NZUayY9gDwmAJJxex2TvJOQ7B/A6oj73HUHD5Vngz
	 fT6QP2drmC2FXaSnJw0MBBxAEhHSXhei+p2MWKEICiUAvyymnU/4JImcQl5j0cpwFh0Ow
	 qCW7JjpC/iEZ8/tGWMzkZM6KAiwI3G5IGlWV4dw2fasOOr+AGsWtOx4nfIEPQAQuAEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4X4Krd5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AD0606A31F
	for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 06:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4X4Krd5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06CF21F000DA;
	Mon, 28 Dec 2026 06:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798437996;
	bh=I4yRJGnj/yBJ0P69ayotuDn7UhXPYW+Xt/VBSzPm/XU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4X4Krd5GuhDY0yiMcgm//cUPasJGjrmzWdFf46b7mk0V3pr9+0citp63qZNixwJ4
	 cLyjQUPimueXv+xgfhwsmSTlv9+dMay/Otgzdhnj4ZVxAd2xrGEupKgNGchjFvSLaf
	 TGnJPWqlkBzfqqQXO1U2Hu3inotw8tdmWa3hR5BRU4NdDFP5TGYSS63WN0mklD5euG
	 5zfzXyCTWgbRmSxP9QOaQHiAXgeMsbwY8buq+uGQd2+Iy6NsXBeThwCryJ1D3KouED
	 zLPR0aBXWs1RtcpIpxadPeWGqVTKiySoJTku+jsYSguhCwCrSS21XmecoRs5SCih8z
	 wySiUslJSZJ+g==
Message-ID: <sashiko-outbox-290040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: use ntfs_index_iget() for index allocations in
 fsync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261228055344.2084116-2-wahidzk0091@gmail.com>
References: <20261228055344.2084116-2-wahidzk0091@gmail.com>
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
Date: Mon, 28 Dec 2026 06:06:35 +0000

> ntfs_file_fsync() walks every non-resident attribute of the base inode
> and gets each one with ntfs_attr_iget(). A named stream of a directory
> uses the same file operations, so fsync() on it walks the directory's
> attributes, including $INDEX_ALLOCATION, which must not be passed to
> ntfs_attr_iget():
>=20
>   WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
>   Call Trace:
>    ntfs_file_fsync+0x576/0x1290
>    vfs_fsync_range+0x1ab/0x2e0
>    do_fsync+0x42/0xa0
>    __x64_sys_fsync+0x32/0x50
>=20
>   ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
>   code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
>   4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.
>=20
> The volume is healthy, but it gets flagged with errors. With
> streams_interface=3Dwindows and errors=3Dremount-ro, an unprivileged user
> with write access to a directory can turn the mount read-only:
>=20
>   open("dir:s", O_CREAT | O_RDWR), write(), fsync()
>=20
> Use ntfs_index_iget() for index allocation attributes.
>=20
> Fixes: ae6985a0d20d ("ntfs: flush sibling attribute mappings during strea=
m fsync")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228055344.2084=
116-2-wahidzk0091@gmail.com?part=3D1
