Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298871;
	b=khEmDu/HdpFOKQwEL4jyz100XkjWO+ysgR4y//t5ONWsH9MOwN71Zzh5DJfoGg73mvx4
	 24pKY+NQXtKOmwo719yT1XiWZJxryaJK+81MrT+4ajn2CfJrAuNahlfWgkxB7jzAcE2S1
	 sPcL6FOyvnu6HmQ51UwI3IPBXTRxtl+14y6BqZav1UQLnPrYst1uYLlqSDFv0EyX3Vx5p
	 ismYQ7kYGc6I5GdZRlc0k13/X3zUcR7JRT3giPDhQtlvgL2YGkMmnMQB3A6iYhR1RVK4X
	 8MEPAON0LAE28PUa+rkHhJ8d5HCpTf6e07vEzk+e6uIFOIsJq6phEs98zx0XC9mzA6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SkTwmNPG62oMIg0fmAkEDjD4knrXCKgpKHZmZ/pqx1A=;
	b=N/IIimEaw3xU/9I1U/h9GJOjergFw62MTtNjGJHwzTdLX1jeU3LuuIZ4+T6kYslqv1CE
	 1VXd8aCK0U2EXzkFI9B8NaCbx97hyzmRphywoLPIqF6/dpp3Me9zAwwVWVG0/ctq5Kwwn
	 ENe/AlmxFc4CsDKDnx5kR6hfkeucMVqIQPW1VEhrd7q8CKuFAO3rb8wdFMgrUtoHehW6u
	 b2HlBk/ZwwU8N5iHzFOPHle/d01LCaozCi9mV/VqudxYj8t0Lz5E6ypDKEhcdK1z1ETEs
	 20x6076MjP1QJ3g/+j3YsEK3z16Gr5s2W0etPeqvSfNJu1X8TNzzxyOdvR+Waa2Y4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faLYBkUf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FDC606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faLYBkUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892141F01565;
	Tue, 15 Dec 2026 01:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298871;
	bh=SkTwmNPG62oMIg0fmAkEDjD4knrXCKgpKHZmZ/pqx1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=faLYBkUfmQmTMRGJLUpgl1JxNafwyF9g1uKjFfr5AKjsPhwmI5IuiIJEDVg68ZNXR
	 ro4H8lQiBqisdkY5BWRL+hZx7gC0LxaOLS6ANFfUX8A04CY6p75OjQ1ZGhowDxBCsT
	 vT5TALIBMGBH4L5s1aOerJh8BIsRThhSfHoGPJqWEabYEv2CpTPzvp3mOTDlFxeVcg
	 WuN6PB2HNO86/536FjoHgyOni1tidMASlSRFgOvAioA8kWZqGHPkHY7/7GAkSLm+OV
	 b9E0qbfvFkuBRs+IBdLMf+F/1rfTK+GEOZ8TRaO6LZ56m7y+Sb6za/vD26dIGz9qVa
	 fikXSofg0UxiQ==
Message-ID: <sashiko-outbox-269793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/8] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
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
Date: Tue, 15 Dec 2026 01:41:11 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, 4-6, and 8: no issues found.
- Patch 3 ("ntfs: read pages past the initialized size of a comp..."): 1
  potential issue (1 High)
- Patch 7 ("ntfs: keep the old compression block until the new o..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 3 and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-co=
mpress-fix-v4-0-e1a889d07151@proton.me
