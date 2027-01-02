Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872003;
	b=GETQTVnxx8IyQLrsX5bWsFva3S7yjt5Q6orodd85LFnz01flem9fqrkJMpblHbq5usjp
	 QyKJZV/u15v+1NVrmZaIGYJCaQMcQNzVY0UU5fA2w0GweRbceWH3cbkc30mSNB+fnzM4g
	 I1CF4Dl9fdQWuLSCn2uaXuz+X6vl9Kg9R5adOiltwvCkyi2sBW0I1d9npCkIjYRUiyRuo
	 jkBFmwM2qeSQD/vaJ9eyYi/PWwESHmgk7Oqadgt8A+sn8cx2xyBVw3N+CJZbk3ZBTFFP6
	 ZnwagbFJKrwJo2L0G9uaUZcjQm3yzioWDYLIP2w9/aqr2I9PDmy957RcQb/LBwOVXNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mBT1omMlaeZYAnCxGSLigOvOBCdc1DgHCm4wyfQ6Gsw=;
	b=2vOlbcyUBV0YUXweGLQia5/n2WiGLa4bxGHRhadv66NnelgYYmmYvO0lycEjRTyzaLz9
	 2RL61Hw31qNVDGJwxhp4jzRK2My4GJfnePo0FjRF8dUjRRXPtkM3Sw/jKKHRdnVwZ0XmC
	 AnnI1+UtvCKU77om95F0YYDLGjK0iy3iJbuFp2yhAU6TLpbs7I27ja/WNj3//oGkGsHpc
	 NSS4W/hnuzZUGsKBaIi9SCtdVIsTVegE3JfAVkfhIRNQfnp4Ijcam9gHWAwWFuEOaLHyI
	 oaUf/uAWL4QAkaI/Yi774HoRjFmbUmftjZHcPSe3gCCPX0CRj9GmBYjLQNLfFHu8kbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMYGpslJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B395606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 06:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMYGpslJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1D3A1F000CA;
	Sat,  2 Jan 2027 06:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798872002;
	bh=mBT1omMlaeZYAnCxGSLigOvOBCdc1DgHCm4wyfQ6Gsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMYGpslJOnEwPXFH7P1k8vcIpBXoKKi44hKCha0a+qB/X3Ok2dbhIIxGH9eh4ICo3
	 OHDaxyPLKwy9ffy+9anu/0grDhTQZqSH8MD4e6W5g7OUDROh6DXkf+x9qlB3EphH/R
	 yNIeIfmNhFZuvJArKIeXVT6hw3b2nYjv0vjMdo+jg4JFBC746jfKN+HbLJ8Z6FMMwX
	 KK6K1NngDuYKhTVpI8EI2uxHQbCv4/OxsrHNYvnEYQtuo7ILCsCye8dIzDMerYGuSL
	 gpMDjGDe1+fcm1NT2yJ1EVAHP6cg2i6AgXcKTySsbkSlSUl0TdJdZ8zCBD4au9w2nS
	 4favcjPAavC9A==
Message-ID: <sashiko-outbox-295222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: mark MFT record dirty after root index
 truncation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T2fDvG4gTWVydA==?= <ogunm61@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102063101.13941-1-ogunm61@gmail.com>
References: <20270102060646.8626-1-ogunm61@gmail.com>
 <20270102063101.13941-1-ogunm61@gmail.com>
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
Date: Sat, 02 Jan 2027 06:40:02 +0000

> When ntfs_index_rm_node() replaces an entry in the resident
> $INDEX_ROOT and the size does not change, the truncate path can
> return without marking the MFT record dirty, so the replacement
> may never reach disk. This leaves a stale entry in the root.
>=20
> Mark the record dirty after a successful truncation.
>=20
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Signed-off-by: Og=C3=BCn Mert <ogunm61@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102063101.1394=
1-1-ogunm61@gmail.com?part=3D1
