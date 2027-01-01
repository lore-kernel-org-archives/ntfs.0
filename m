Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819059;
	b=Twpp6klTgXt3Oql1qXTaClxCT2CDyaI1/cCMJG9158WW5pP/j1TjDEnwLJCVy9/2JPz3
	 H8luG5etYxRanUjY8Qel0dTWLlmVCef8NC4Du1Eh0NOJddivEdsqWWjuD8PVoqrrtPfR0
	 Z3CxCF0gMojWXTSvnPtVsikIkuHoaLAZpGoKN2CFZggudHmiU2YhgyOBhaLW9KQhJZRB7
	 UHievQDHAwFJjeC69MdafSt6az0eLfO83iH2dXOCDONYN7Obj/OuMKwUgPueo+kqoswKz
	 v+87ujc4y+wG9oXWdZCQrkPxACYWwHyM0gimGiw5hq0/B8yUK746CCsz4QcPKomCWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xrf5F5CTXbrt6RDOyNARG3Sgbdg8t8WV9/INzkGT9mA=;
	b=X+PucGSdnGwozR/q93UkIm+F1UmmcFoENqwP/sbwbOlUm986mndLa3zJRfRag7oPIa2Y
	 sFZoUuhqMUKPcrquh+Nld1L7QGwopZYycja1I2xoZevCg0d3kAtv8lvH9t1vdJdXbSyok
	 ie2h3/dQaruZJZ1crqNV1akhMAJnXh8Bufq1zyXrZRaKImXg9u6XitQ7ediZvoEJUHZt9
	 1CVNcz0MzxnciEetKm2M1ugWXhcj3wKus/1RPQeVF8/UX+Zy9GTlW+Azv5gZ0z513MutH
	 ZzCor8IQsTaxM65eMkMNIQ88dlpnB1u4hE3tsYbaF669iB7tDiTHu5buHYNxqMn9jtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMU56Psb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CCB606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 15:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMU56Psb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0C91F000C4;
	Fri,  1 Jan 2027 15:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819058;
	bh=xrf5F5CTXbrt6RDOyNARG3Sgbdg8t8WV9/INzkGT9mA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NMU56Psb+s14enFyJpOB2ptEzSY5B2rVxyYtt6i2jhwRD8eupQvPQqiP5kcrGfxZp
	 MshoZC7bZl28fmKBXd1scjEybIoDaDGM2F/WLUoUL7+sj8GiVpmRGGRl5CtE/MhjeS
	 CV9bNnvU5i9Lw7h8QrEcczQJr/izzTbWw8E4LN+VOQH795zsIj69Gil0jzToju7xVC
	 l9JPd+JGqMGLVW3UtPDvNrW1YXqfDl2KcilCXI3mAz0A86P8p1u1NKlv52gzwSX7tX
	 ee71SOVe7w1d/e4nouEaaRa+flntLnB6wvNdIP0LrnwyKZX+f5yyWtXd5B8BMbdrUI
	 ajCCl8QGlbA1g==
Message-ID: <sashiko-outbox-294836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: reject "." and ".." as base names in
 ntfs_stream_path_parse()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101155015.1075266-1-ptilopsis@cuc.edu.cn>
References: <20270101155015.1075266-1-ptilopsis@cuc.edu.cn>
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
Date: Fri, 01 Jan 2027 15:57:38 +0000

> With streams_interface=3Dwindows, pathname components such as ".:stream"
> and "..:stream" are not handled as "." or ".." by the VFS because the
> final component includes the ":stream" suffix. ntfs_stream_path_parse()
> currently splits them into a "." or ".." base name and a stream name,
> leaving lookup or creation to fail later in directory lookup with
> -ENOENT as if a regular file were missing.
>=20
> Windows also refuses "." and ".." as named-stream base names as invalid
> syntax. Reject "." and ".." base names directly in
> ntfs_stream_path_parse() with -EINVAL using name_is_dot_dotdot(),
> consistent with other malformed stream path components.
>=20
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101155015.1075=
266-1-ptilopsis@cuc.edu.cn?part=3D1
