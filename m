Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237740;
	b=2LIoWf8F5JaT1c+KFKBLMKhLXMSdiLlt2iSCj4PPp4tm50MLbYPg5+9kGhPcL4y03B2D
	 JltzR1cJ+T0/MS+VL7NPsjSk2sDmfieXJKinKFnpYi8DOylQP0sEIyWLw5ayIBhoW4XrE
	 37/dts70K9TTVBNXKP93iptgdtrthrN3LLlTTpM5mnZayFTRnbz2bUFwzNkdLpNarp5hs
	 8p22iaUtEz6PY8AeoDBZb8aj7+t0TcPUtIBlRefkdXSPwMAy8qJ0q1JyBO6SyVhbXm39n
	 rc7q34ALh6HDvfTHGXNwrSzs7x6ySezci3aZMymLfNfga6Jki1FukY1F2avGojxVbug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237740;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ov6X4G4/6zyO6mYApXSdgHOASVbT75iXFvfvJ5xLNcA=;
	b=GNUilHevklNFyMQnkORcJQd3U2HvRUhhErEYiKDQ1DFqKfpbr1f1f/9mvkvRWyR9GsIe
	 7ctamEDbPtmG3RS/7WNVTYLT2jCSfUC4e4RQUZ2LpSj0PjmTnvsbay4d3iih1oYmOEa4S
	 ZNgcb3Wb8XPknBsCxRPXqwdxK519xrCo8uQqZlRhhXXjGbHHcHK0ZMBpj61lLkhiL3Duq
	 liRbwoqfcI34tm6ICVwyKQWkN67UyiL9/a1VGLzjWJPz3xRf973kQErA+ZyX6M9ijRTBk
	 FciftA2iK/jsVsUKADDqXghlFZD4lNqFuYpt4a9RNb7Cs7FYYHpGRf1K51iwC25z/Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmuBKGAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D3D606A31A
	for <ntfs@lists.linux.dev>; Fri, 25 Dec 2026 22:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmuBKGAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024471F000D9;
	Fri, 25 Dec 2026 22:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237740;
	bh=ov6X4G4/6zyO6mYApXSdgHOASVbT75iXFvfvJ5xLNcA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hmuBKGAOJqR/y4JLM+eF9i0Trs0/dqivgipl9X9ppuR9OAbiRUZJNnljKg/9vBv42
	 phGpUXDWpWbayUS8AZOo9VW/01bg6DEYxqVP4JRuPG8E4E+0Go4CWwqIE/7+7FyW24
	 FIB+XypprgJ4alQlO0aIlOuq/J4Z9mtfPtZ9L0g1hwnNU2/N47YEB0DwGlyUhozbwl
	 t8Wg4sZWpW5lGpNAF7qXSJiKocglM6k/IPURnGH6zAlQhwgVrJQlsu2SOWCOdKMHo7
	 fVIDA8wEcLZYqQJZJ60iEI1yreCWQpuwpOI1F5TJV5Je8V9eCzRg4/jB/s5z2jaVJz
	 g/o/xermzJSLw==
Message-ID: <sashiko-outbox-288485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: correct a wrong link count when reading an
 inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261225222005.493135-1-rich.varone271@gmail.com>
References: <20261225222005.493135-1-rich.varone271@gmail.com>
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
Date: Fri, 25 Dec 2026 22:28:59 +0000

> Commit 43d83fe1c083 ("ntfs: prevent modification of $Extend system
> metadata") calls ntfs_is_extended_system_file() for every user inode. That
> function returns -EIO when the link count in the MFT record differs from
> the number of $FILE_NAME attributes, so such a file can no longer be
> opened. For a directory, everything below it is out of reach too. With
> errors=3Dremount-ro, the first such inode also turns the volume read-only.
> With this check, 173 of 2,500 sampled files in Windows\System32 and 6 of
> 2,500 in Program Files could not be opened on one Windows 11 volume.
>=20
> Windows accepts these files. On Windows 11, files with a link count that =
is
> too high or too low can be read and deleted like files with a right one,
> and chkdsk without /f reports no problem for them.
>=20
> Dropping the check alone would not be safe, because the driver uses the
> count when it deletes a name. If the count is too high, rmdir can remove a
> [ ... ]
>=20
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Fixes: 43d83fe1c083 ("ntfs: prevent modification of $Extend system metada=
ta")
> Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225222005.4931=
35-1-rich.varone271@gmail.com?part=3D1
