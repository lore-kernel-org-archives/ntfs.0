Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695165;
	b=YYF6EhKUAdq1dYwM5EaeDrDDIyc749pC2NTigZK1iocnAuod8dNVhC0wAsqY9dB2ixMv
	 sE/GdniFZrU74mApJdKIQnroP6UUj9qydA4vldxAe7Pg8tFfpKS9Q7pM8jIKi80VLrhOG
	 n+1VE1D3HlX6fDOyatFCSS+Wq741L1brBZzrAJOQXtCvPoa700P4ivFzOx319uM+3D1go
	 itankIJ5Kl8YZqC5UnyCVlzBZ3Cl+byOk3r6z/bc3Lny4+uoS2Nvlndq0YXxRmP9B3XL7
	 hg+ye1pRh/lWZQfvjztFy/oMjl8sIL0CwolRjW35Peln87IQHnI/6+pejbpW7lnDBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cuOIIL1/jSZ5wQaS4KcoSBC2DAZCVWMlRxYh4rSkru4=;
	b=v5JdLe3JOiVD6IZNzyr9aSa5IkYOf+V3KlBH6Fo+V2DXMYMjafP8otmXPCdxFSWE5QEc
	 u8V/2Dd7V5kMcXaFqWXGYj/WFhc/fmKrOPYv9KpIdw/209+VLDOYmX9+I+LA0iXpLHHIE
	 0/PGhdFHIl0IKFv+KzYPPCMCoCQtYAzb7G1fY8wULudXTCItTFvBCQJWCctrE2Hg8aEuN
	 Ad7Li1isbu5KhfUf/RGr3mjO7a9ZORB8IkcrWj9IaTVeDCum0AQS2jp4Xnz8DtTser1Dr
	 8xhmiQc3GSNNFkUtAJDy0R2ITtNVm/6gYR0NorkdBJRfBK/Jstk/1ZvjIO2diEgj/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWyatmwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A7E606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 05:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWyatmwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B32E1F000DA;
	Thu, 31 Dec 2026 05:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798695164;
	bh=cuOIIL1/jSZ5wQaS4KcoSBC2DAZCVWMlRxYh4rSkru4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JWyatmwf4v94n3cf4uYHRP6fn2lnyOArPr7RdmYfrZSj6XQ0Nuy7ON+W1Fl01oU8K
	 TxVFIBzQ9f6KxIh2sqfNCLOMdu6EWH4PteEOjfYxruWF4z/El2FIKSitjMKZBAabh+
	 IKLGrv3ESYsEiFiPY+Q2gPd/JN/94pFXshA052M+mfNBmrkRu4lX7HUZi35l5vROs+
	 LhfQxaYoGdHsWTIo3BE6s0XA7rbT8npK6eV6EP1MJplMB5Wmf9ilp+0Cu00AJEjLWd
	 WSx593MrCM/N7OVvORnIkPEyRqez10v7EmtFtgVsvlrflTs1f0QTWDyEfX/tEDdraU
	 Fb85m4tFZYZnw==
Message-ID: <sashiko-outbox-293611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ntfs: lock named streams and base inodes in rename
 order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261231051454.11828-1-linkinjeon@kernel.org>
References: <20261231051454.11828-1-linkinjeon@kernel.org>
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
Date: Thu, 31 Dec 2026 05:32:44 +0000

> With streams_interface=3Dwindows, stream ftruncate() and ioctl writes
> can take the stream i_rwsem before the base i_rwsem. vfs_rename()
> can take them in reverse order and deadlock.
>=20
> Take both inode locks in VFS rename order. If VFS holds the stream
> lock and the base inode comes first, try the base lock and reacquire
> both in order on contention. Validate or claim the stream after
> reacquiring the locks. If EOF changes during privilege removal, retry
> write checks with the original length before changing metadata.
>=20
> Check permissions and set-ID bits on the locked base, then release
> its i_rwsem before stream I/O or truncation. Remove privileges before
> fallocate reads stream size. Serialize base timestamp updates,
> including rmdir(), under mrec_lock. Mask directory set-ID bits on
> stream inodes and limit posix_acl_chmod() to mode changes.
>=20
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Reported-by: Wahid Khan <wahidzk0091@gmail.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231051454.1182=
8-1-linkinjeon@kernel.org?part=3D1
