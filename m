Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935560;
	b=SwtiRyLPcPLSuuYNnU2qibvjbz4DsNPFEwlAABQTuURNtoFWuVp2+ev6KrYAzwAgQ3Bt
	 NjtXq5yfv5Q/x01jRzUBnPlC1sIharZI4AmD/3efUQE+dzbcT4+eQIgBHNBRr5DydEO2X
	 sa2PIu2cM2ClajdrXPK0zry+T9rjFrTtsxLWLAA0EyHWHgXpS8dcgZ9FabNLE5iffiHtw
	 7PiC4vS/CUQE7UU7IaldmlJ7UwHHISSbjumEo+zznTkCOmOIhoLI/MYW+7gjVYzMwZ5zp
	 RvCNboeN6C5TvM6/Hf/hSwecj5Qn1NowQEnZ/b7Byw0TxIZfWAb2gshx0urzZ/H8Xfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hwfnAJ1nf3AyIpqGI9ASnchjBefRpx8dttJ91pIzskA=;
	b=vHji54fx553nBYKuyCPRyd7q9CzE5cJcdbDwQ0R5OMQOQEX4Ow1lE1kJR+BGjYVOt9pB
	 kYTpujEAialjcvkgHJkYJo67TCNq6RqD+hB64wCF+R/aoTACUE+MpEe5ib16kCcO9y/EQ
	 J8Z77JJ1EobvT03WhDX19KELJeDvZcKtE8W7libSVbfK6WGXpvqwrba7KLvE6FNtdvOGy
	 gJY/RTgPBMDkaBJSLu/PgK4MsiPrNqe9ASMPMNXVDEZdu+2JOvOVRUrHFbaDzI1Cx+f2D
	 ztiUYGRid85/IKHatSzf4frBv6PwxN/WI3/JeTBTp5Ir+XJRh54xubTFEkLx4RirRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIdZtCKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51218606A330
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 20:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIdZtCKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7EAC1F00936;
	Thu, 10 Dec 2026 20:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935559;
	bh=hwfnAJ1nf3AyIpqGI9ASnchjBefRpx8dttJ91pIzskA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FIdZtCKpqEnBuGD5g4AIiKdiG3JXhlvtOy4eHyzOWbwjWPGeeCgoiwGCVX9H/vJKa
	 QN5rmv5P+vC2mFifwbM1gOXhToik2D34KmXxbi072lH2UJs4QDaYsThs4/QHEOR8PZ
	 OOCJ0uGaKpiHiIwnefNS46f/sfrA6M2PM+D2LhKIOc1UhuTWubjSERQqBeXwiizLgt
	 UJOJrSg1N3fUu5a8C+C2Bn4YLN5CufPBE9UOomSZEVpdYHnCoaWRxngogii0mereCn
	 KYhRVuCGesgu7xLBhZiDk/eU7DEl2r9hoc9iR2gtpqbTRQpcvC+Ts3ip5gZPTZIUze
	 7fXVb6BGC+HMw==
Message-ID: <sashiko-outbox-262051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ntfs: zero the old end-of-file folio before the
 file grows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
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
Date: Thu, 10 Dec 2026 20:45:59 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-ntfs-write=
-pagecache-extend-v2-0-3d196ecae3a0@proton.me
