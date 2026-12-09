Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821270;
	b=fFlcRvJ4AWhZb2Q7aHEaPzzVGKLp8eehj7uoXQgc7VZ196B8+asBuH5GfasaYwugXNp7
	 Mro2buVv3teJDVO0a02HYBU/lVsAI/CKVaQBf6W12iBlWlfnCjJTzgFKTjgbzZbSMnygh
	 24GqVZ3t3utAf+nAZtZj55MpKpniJRs7bA3bT5nn/xmDuWyhNE1V9vQwtoYVvZA+mfEF/
	 nQk3NcZdHwoTc8x2rB58GSSdlPJ/trOV2MyfkVWGS32a7185zZrBUsu86kin6JkNTUsC4
	 9zkUPWBBBge7OIHRyl7yIwjBIsMi+3gzpbrDKyTzFYuwGgtY50jl75moHSEn27dRkCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/3dgop6iwLo7VSoZqMPljx1D9lczivpioXjwI4JRNSA=;
	b=cg5txz3pK2zWgSC77aaU+KKnyW9HRP+TubdKPxiy7fLE5JbDgSNX86hWv671E7mBnKOq
	 KbRT8zFaAwytKvsxu8/OAu2FbKTRgDQsdQwKpy/Gx+Wf7hHQOySIl4ReYqCMdmLfQvKf6
	 pkDFoct+2Gv3f7l1FY028GIsiA8AjvD5RBGMmgiFCU8257MUaYvzNmX2OD6g8WHywa/gB
	 K4u3uxmx/HCjOSO3ud7NIrvY5RdJ/qF01IYa18qdcc5IqiBWdn/RCqPH6ouhtQ7xplyVX
	 aN7xgf43cY6iisUcAcrc7cqyEm8rz9X7H2cYDHmEwiR3IDv1xZdurVnf67nSOfre/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzjIfMOU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DA5606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 13:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzjIfMOU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20951F0092B;
	Wed,  9 Dec 2026 13:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796821269;
	bh=/3dgop6iwLo7VSoZqMPljx1D9lczivpioXjwI4JRNSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hzjIfMOUrEfazJHo6He2g/bLjmOCVN1tKogHrA5Tab71XBs6nJ565545tJounY8VT
	 DrRFXHJnxN89XxpS/tbbEEDK2p4H++r2ZXsa9019dgntRf/H/sscbFgXlvJ8Id8RrM
	 lXauVmgFFv1vJzIimNGHIdPE8hfrfl9zIFSKM0Hvct2rbt8sfDqL31WF15CfSkPOXu
	 e8/TfJZMw3qr4OOQT0iTv8Spfjr7/m6ash7s0Olx6ymR6ObGMGtq/x/RIb45oeFaAb
	 BtokKlBrF6vNVD+3GFteeQAW28iNVPoJnxHIGxOVHnpBNH6c6u3PUWee/j4fY/rOHg
	 YzfBU3hAnlWrg==
Message-ID: <sashiko-outbox-258767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ntfs: reject update sequence arrays that extend past
 the record
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: ntfs@lists.linux.dev
In-Reply-To: <179679050829.1673912.5214935279609549711@skku.edu>
References: <179679050829.1673912.5214935279609549711@skku.edu>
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
Date: Wed, 09 Dec 2026 13:01:09 +0000

> post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, so
> usa_ofs + usa_count * 2 is the offset of the last update sequence entry.
> Both functions accept an array whose last entry starts exactly at the
> record boundary. Their loops advance the USA pointer before each access,
> so the final read or write starts at the first byte beyond the record.
>=20
> Reject the equality case in both paths so every update sequence entry
> lies within the record.
>=20
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179679050829.167391=
2.5214935279609549711@skku.edu?part=3D1
