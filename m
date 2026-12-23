Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020937;
	b=aKqFc2PRgsU/KwhwKJPBzCVVSG4amKlw9wL4obPB4bIGL77K/xtNbNO1owGk/gDxZkBl
	 mOVUCEwhEXptUaNiBhFsXHwyJSzMxNpWaT0itakN/khqzeDH6qZF8vdFtIC1z/oKzGq1W
	 2KSCjY+qb5iwQ6U3iC3ciio934DMsyxPcC1FtXMJZQuegWymNP53ck6Gsn0xCUIc5olnV
	 TLJaNVr9440f5NbBoxgDXllXlB9VpHCdA7sVnfP2dB7Eqm6hLzDobfKNbnEjkL5bNyoGh
	 9Jwjnt8lyFM+diF4JNMyIMOU2IpllZFFCswU5bmHPZ6oPbMCbfohG2DTFTFhTRCVsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020937;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dNMBiPv0gEBs7lSuC0IZ1c/nqXF8fnA/gh54IDj1De8=;
	b=GcaJVhSC8o0JAVkTyqYR4pSzQ3S/efr60DpmBxo/rI3K5/YCNpILKyo8/PH6uNqzvEdn
	 Ia1t6+wTupguhHq93KLS1wh2jZ7uAuxnwkyqqFmJGPAS/KabbwIghG/EDOsFmw2TMUYpc
	 23ORmrytYuVak8OkpRqE8lhv0rJXDpuL8JaDwWsjyFbrKNG6/lhpoyZWE7h8n8LgSFE2Q
	 OLol7DvXubVvNT0RMu9f/cNO3d1oH5sNPWyVH8Z4kZrMadRjrSrO198MkPNK63Am5fFMj
	 KhhAmo1aaJ12J4xNhE/Jy2XSthVGMGiQ1I/qBlFE4DWZDWtFuLCSrGMwN5YioWvjCPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBxFyqKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A8B606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 10:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBxFyqKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4135D1F000DA;
	Wed, 23 Dec 2026 10:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798020937;
	bh=dNMBiPv0gEBs7lSuC0IZ1c/nqXF8fnA/gh54IDj1De8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cBxFyqKmY6XbrVfHCDMqIGJ8yQGG/mKFgiAPkAXFGvrf8GXNSCkdckwG2ZA5O7aCO
	 7iD87uBaBPnDTo3gCSaPjFDemPkpomyByakcE94Onf3vD+tMDfUsT4X/wCyhq2Q58s
	 TRxyJg5gQnRdcr3lGPbqDCQF1wc7pT07rHaOv2LJndtoMx0sbhZeW2JKcnh59ZBZem
	 pVgYXeJCzdsPBin/bLp9HZFGQb/+Ft0L7V9h07VT4cCT9TV9UJ1e54L+7zWcE9zFJj
	 GtS46iU2+b2Z188nU99pL5TYGyIJbMoiQXW38pnK1uvBTZ9355pcvvFQKYbyZrpb8w
	 5ul3J3SibmUFg==
Message-ID: <sashiko-outbox-285904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] ntfs: publish the in-memory sizes under
 size_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223100034.2087236-1-zenghongling@kylinos.cn>
References: <20261223100034.2087236-1-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 10:15:36 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("ntfs: read initialized_size under size_lock in the i..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223100034.2087=
236-1-zenghongling@kylinos.cn
