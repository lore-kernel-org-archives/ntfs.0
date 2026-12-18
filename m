Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578177;
	b=1XY5OHXpOwohpEaWPVX3dFAvNnFqKFyFZWNESpSCU95XZuNv1d/eXgxrcDR3H7JhEysb
	 AewPgy1snoYXBfM2VeLc3NbQxboz/8LVpjVIJ3R7giLmQs0yoTDx/QKLWM2hrj9KvTKTp
	 VXMJOlYpziequ0gvRjWFRBxy5dB0oOkprGXfNa8cES0g8uzSCzKc7jd4ZYGsl1nMW+iOm
	 bQVR3NC1cLfUDaOFaqTsBcrd08BgOxDZ7GE7H/IR5TP5crJKAnJfm/MUPQEgkXcGEXLCa
	 bYK4iCQmR6uoi2zIaUGvdpAU5Rpe91LfxXvrMEQhnTeC/sQMKdy5cxhIPVHbO6YCHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hqN17LL4Th8bMGSt4BDzK/DKcUyh9TNXZagjICe1gNg=;
	b=eBcwOwmcbhSeMZpC1cBgzKVNmq2BzxMcEItb5a6zZfkROhNcJF/yvzxT0pMFueMQKaGk
	 /+uNep4S9NhKuhiZHmV0VYkGLtIrARVntQstIUmmPIWY5AI7H7BpYfYEQWIyGDY4ulXok
	 Gj40ezg/3etxeqiIoXR0IQExkGPyzYz1qxDUsIqieyr4VKUoyOW7sCC1ed9LCrP9yrAGA
	 VPHpQ3k+6fU3Y/CANwrHB2lFEJ5XM3hkynWELpGX4RNxclJLiGGZ1idqS3M6XhbVyFRJg
	 +Ozp6f7NYnmbf4b35gB1nGDDdccnETKGSqJKp/mdMixiCP8ygtUU/pMGVIR6+Q/HQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZC5Aned;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236D9606A32E
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 07:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZC5Aned
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F171F000D9;
	Fri, 18 Dec 2026 07:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578176;
	bh=hqN17LL4Th8bMGSt4BDzK/DKcUyh9TNXZagjICe1gNg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZC5Anedi5gPVYIf1VgZHjLOacvOw+nMtcI7BCS4PXDKC/gsK8zBcMv8riFJhrlwA
	 L7yVjrd0JffcjX2hPWvrcEFQql1gXM6M2JRs/byHReKpYrMJoYB0MtFwNIyI1ky3Jm
	 Q+WtJjdjbJHKAc5THBGORSEuMKT7ct8sA8SdoWtjtRaseZLmvaL4anwHHrk7NUfu06
	 rqB4Svsr/CyXgAIbkXHq8z3SyKaLDSRpInBfCVO4dltDbvP8iMKXtZ/SHrNMa/n1VH
	 mkjE/CD4h1QV6//rMjHlpayqxy48eao314wT2p/X0BU5cwgAtOo+C8dtvRsdz7heph
	 YWgxVoJLWBwjA==
Message-ID: <sashiko-outbox-276890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218065655.2253323-1-zenghongling@kylinos.cn>
References: <20261218065655.2253323-1-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 07:16:16 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-6: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 1
  potential issue (1 Low)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065655.2253=
323-1-zenghongling@kylinos.cn
