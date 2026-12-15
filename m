Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352401;
	b=v+gA7hNUIBVGX+rhPOA4lHkj8Z6KzfFOfEwW9auZvAW4K29GFboyvbfguYHA32yrxqzH
	 MR8ERqbeydaFYz6T/tV5e5ury0G8AjTQEGHLG0Muhgy90MNkvLnXtrzkQt6wyQqtps4w2
	 Jlp6/LPcbYxTJkyZNYWteLsc4nbF30xMZveP+7+19rpPsBYcLsoiwTh/OXmxtevIccqcI
	 wECYkvZELFxKCW5BHrx1Pbrjm3USqTdCg3PwvTdmMjdtNVK035XlO9mpKInYiO6q82Xi4
	 yZ/lu299Xno6DEe7VDvoVrkJa8i4dbntFPJ2z/f6SrHX2RLA6LsMgFx5EynKoETpmww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352401;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wQwZEmaeJnf5nvLAZUUfkYbNcujQqftQpW7Ij0qzdv4=;
	b=imGqPAI8cz9rxdOTF98alac5B3mhZdliWKUlPXDt6QwSaSBU5SzHiDaw9PEu+tEZXiKz
	 ORuDfPq+l44RaydjWubwAXRdP0yai9rVrZTWrw339aEcNKNfoF+sodrDM74x8CNVvS/mt
	 ExC5o3FRIMIcWMv+42rkfrgBEOviv2sb1VkU++XTrlhSFQUCVImZtydWo9/rcIVBMhef+
	 7Wh5v/vw+4aslvkLPvQBM2ztVI2YPNAXYRQwBJHqZam0c9PBRmz7mt/tNhwUZW21W07dR
	 1kTyezuxYDldIKndqrTGsj5ZhdS/xjcEmXe/60p42ruUIAT8EMKZLGnoS6UCsdRp/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jymnfB+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70156606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 16:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jymnfB+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341FC1F01565;
	Tue, 15 Dec 2026 16:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352401;
	bh=wQwZEmaeJnf5nvLAZUUfkYbNcujQqftQpW7Ij0qzdv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jymnfB+pYzq5TFIyBqnrI2mxxv9jqpCGGyseQFEuL5MNa03E8AYyrefv7osuZ2Ryk
	 VXfV6McYP2Oiy1+0eqc0jXkBhA7anlF73T0e9Cyq+UnEah8ezRWOd3dd7eXCclIwa/
	 xJlKbOryaxbpVCZTCm7pvzO2jA3j1mFCTcRWaqqYmVDdFk8sxqOFp1qKKC5r4b+5HN
	 JVhBF2nEycHAi+6Awzi/fzMIzKXZ7g40uCxvEvNT+qXwsH82wOU9tm7mu8uS9UTKlM
	 6n0DQ5i6j9Zpj79MDgiBj9CRIAyQ/UJ+DKOeDgdeF7YNzpXclreYTaveoG2RLeO3CI
	 WJ3Q7221f3HBQ==
Message-ID: <sashiko-outbox-271076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: require ownership for system xattr changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215162040.4109321-1-foresthhys@163.com>
References: <20261215162040.4109321-1-foresthhys@163.com>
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
Date: Tue, 15 Dec 2026 16:33:20 +0000

> ntfs: require ownership for system xattr changes
>=20
> The VFS delegates permission checks for system.* xattrs to the
> filesystem.  The in-tree NTFS catch-all xattr handler accepts
> system.* attributes without checking ownership or capability, and
> clearing the NTFS read-only flag also sets POSIX write bits in the
> inode mode.  An unrelated user can therefore change a 0444 file to
> 0666 and modify it.
>=20
> An earlier submission proposed the same ownership check for
> system.dos_attrib and system.ntfs_attrib*.  Those three attributes
> update the NTFS file attributes directly, but other system.* names
> still pass through the same unauthenticated handler. These names
> represent filesystem metadata and cannot be handled as unprivileged
> attribute writes.
>=20
> Apply the authorization check in ntfs_setxattr() before interpreting
> any system.* name.  Reject the update with -EPERM unless
> inode_owner_or_capable(idmap, inode) succeeds, which permits the
> metadata owner or a caller with CAP_FOWNER.  The normal setattr path
> already performs this authorization.
>=20
> Fixes: fc053f05ca282 ("ntfs: add reparse and ea operations")
> Link: https://lore.kernel.org/all/20260820073902.136352-1-zenghongling@ky=
linos.cn/
> Cc: stable@vger.kernel.org
>=20
> Signed-off-by: Forest Huang <foresthhys@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215162040.4109=
321-1-foresthhys@163.com?part=3D1
