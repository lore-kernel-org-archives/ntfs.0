Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012213;
	b=dYx7HC/zOg0y4XKcu4DRWmNd0NN2DMNFMw7mvG3ZkyOVNfoEJv0UWhyFz8hN5uk++X/2
	 ZlY0XCRkcIY6GKzcpJSxdh1I7+JeXh1L5CJo64wpXDCZbOnYVZ1IbGm5D3rUmPRNtgVeK
	 mfam98utcBKLopMvgkV1PE3ba5EfByETpxi2wSGC2ohmoITQ/SPJCP5/Hn6DX/DDmYO70
	 Y0MeUSincacFRxnXuTExEHtPxy7LIBxACzCVA/cTW1TQKYM9etFlv9zlJgCMOYDOG99Jp
	 dhYAZsyZ1GSHIkl+GFin+8YXv/pNHDwcdSpatC5JJhAGy1Smu53y16eJ3RtlBnkzbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+pd5MmnPewqH2AqucxPL4bwjkqkjsec9ve4XVZt/wp0=;
	b=BUng4L/xsDyx01Up7V5Z2k1s5zB/Xx++qBpWEAditBmFKsehHWS+LIoVWthgm31hs28w
	 p5diCBqdYUaBluukCaApH699fDOd/JS4BJ682h5GU2jmEz1IxqZ9OOAiL3/11NexDSk9y
	 A72h8qPMD9Eubvnc6LEHD34cKYys0MjgxnE7t2ZccQXXQ17r27yJMUiUMM2wEFhoe7uPI
	 +xYYi/mtI5c+cR6MeUIisfRsvx67/k6rGsgPvHyvKn/VDI3Gn3U3UaLC5pXPq6zJctEgG
	 tCGMtlKBJ7u+ItyN/1tyOB3pIQCwxxceh2DeT1l4MPuDt9Q9jIRcBZBb0YViOJ6Zdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIynu9PN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8142A606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIynu9PN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495041F000D9;
	Wed, 23 Dec 2026 07:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012213;
	bh=+pd5MmnPewqH2AqucxPL4bwjkqkjsec9ve4XVZt/wp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WIynu9PNiBYXCb2c6h03rCJz//SrfuNQjCFF1X9UhOXLKGoLWhTWXTx4juxNLZXJm
	 2i6gD4Pm+rBSEpfzrKqyGnMQkEHEPlPskX0xVxeeZAznB+AOOuZWZKz2NczLtX/ucv
	 OOCq1S+XSbm2jiL8dvCVAO023gEIG9BGgNZaKAPURmoQcrYbMsPnd0mcNTIFVP8EZC
	 AcL4kwnQnPMXQGqT7Bs80Hkbe4P3Vnepb4AMmOjQNUBLaF2BAgwgs+AcYpSMuSTGRH
	 9WZ3K9iSL0AVQS3I9VKgdXbGcNYceH6Zklx5GDBikHzfjUzWljGNMYTBudbtMSXvB4
	 cN1yvxKLeYs5A==
Message-ID: <sashiko-outbox-285743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/10] ntfs: add large folio support for ordinary
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223071424.2567274-1-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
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
Date: Wed, 23 Dec 2026 07:50:12 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 2-4 and 6-8: no issues found.
- Patch 1 ("ntfs: read compression units without the block devic..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("ntfs: keep space for MFT growth during delayed alloc..."): 6
  potential issues (2 High, 4 Medium)
- Patch 9 ("ntfs: invalidate the page cache before fallocate cha..."): 3
  potential issues (3 Medium)
- Patch 10 ("ntfs: enable large folios for ordinary files"): 2 potential
  issues (1 Critical, 1 High)

Detailed reviews have been sent as separate replies to patches 1, 5, 9,
and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223071424.2567=
274-1-baolin.liu@linux.dev
