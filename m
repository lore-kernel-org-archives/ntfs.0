Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049230;
	b=CSpXJc3C3FMQ97Cyw890mafVjs4Pbye77GpwIv7HGyG5F/+FRyCFcAJjim9RAoIoh49/
	 BboAi7KGmsq9fDVWAtQeNhj9fgtMLT5IpbI2uKKk+zMm1tfFG8NSmQVBmAAwMIuEAs28f
	 go7khmG30OvrqKUbeTZvR1zv/h/k17YXLQR9+46Cx93BEZLGg5VNsdsPlSsAMx7t/VOg4
	 v0x6Mhkkc2sNvrReyQWva6szcdb7vaeFnsUZ/q2C3QLuMO28nSmAdaKPbnTBcLzORgvp+
	 ivfg4Zd9vB3NPJ/vJbqQyESjdRODUbFkMegIsUWPx74wx0GHjiSaolt5RhIrhRBesDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=at/JQmEUTdrESPJlQO0og0sXL1RQj8PY0b/1+E9cHz8=;
	b=kwi2hzNbQxSC23NlydED+LjTNOIHpk3Q4rhUvnxtm1smWY6cYgm2nqteE/ouWtLqTbT/
	 LM1emQ22xNkBZGEqCPU2IsIz7kRSIYWv0vp6kZ3wZidH0Iekq4/0BfhkdCJMBmutG30ry
	 2XSvG7t30lH9MfnzwmcF80kpO9egIVSXI8K6nd7ycSDS+0czHk1Ia8leX687rucXXpVsL
	 o1EyMtA5tmr3iwgyq0iAvC3naZjtMadNfuHIttKPSf5KGm28GbzQCgVON5XFMKbnEg1lr
	 OOQ51u5SZQhYlF/Wmk0Ag52s6Gb4EcT3P+veVroRPu1EDxDz05P/qC2kcEnIeYQzYkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo7CAZTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED42C606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 18:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qo7CAZTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604871F000D9;
	Wed, 23 Dec 2026 18:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049229;
	bh=at/JQmEUTdrESPJlQO0og0sXL1RQj8PY0b/1+E9cHz8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qo7CAZTCPkWENaXwDQiTo5QvpabjR4OdkCjmHFVxBZv1vTZIbylo3BLhUFCjKP9V6
	 vqKd/0Wy/SmbmvA3TBdjHugrhUHDymoohtPcRTK2JhfIphkqXn9pj0m3tPJeMShZs7
	 +eY/A/T5lU2TEShs24yNWZHacSLsJzpmeg3cGWIBM+FIQ7d78GBqy8Gdr00/3K1dlp
	 RURCy/0n07wRoDZS7iljtaXJSJoS6YZ0aXsACe7dIPFkKIuBR68CQcFuCj/Va2NIwi
	 PlIvu97eLBpTiVlWaMOylRd0frabrk2FV7HlAefNavRtiPp0WgOy7eNFnFHdk6hvnn
	 D3HIGNY6ia6FA==
Message-ID: <sashiko-outbox-286519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: check attribute header length before reading
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, ntfs@lists.linux.dev
In-Reply-To: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:07:08 +0000

> The do_next_attr_loop label in ntfs_external_attr_find() only verifies
> that four bytes remain before reading a->type, then unconditionally
> reads a->length at offset 4.  A malformed attribute record with only
> four bytes left before bytes_in_use reaches past the end of the
> resident MFT record and triggers a slab-out-of-bounds read in
> ntfs_external_attr_find().
>=20
> Require the full fixed attribute header (type and length) before reading
> a->length, while keeping the existing early AT_END handling.
>=20
> Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find=
")
>=20
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175856.9395=
2-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
