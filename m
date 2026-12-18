Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582534;
	b=dM8WlE70O5OnwDNcAcPCvH753ja8FctDjILoANAm+UJOSKo0i71OGEr3Ucen41AAm6qq
	 xyKPTia1VZ4Fzl5HL8dy7tY5qWmLFUFx2pDGQDjJufJfzdFaytYHkQf2AO7qTeyVz31DX
	 AV1m2wScJew+ZnAvu1ZtgTYgxJN5rvaF60i0dRI0OTH2GfelyZKAWjfn/aeNzvgZIrOFR
	 vQRCynURCb5TzwP/VvRQ3uc7ctVkg8w5JPe0sqXEiO/yuZuaO/W026CuYTgmO4QfA/rc5
	 zZp4tCcT/qDcJtDNgCjLWpkfZROXvRkH3o/66lMWQW/JA4SSQ20MONhwb5Ovt0MmXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4++gwxCvfGwdXfFYhy2aScPFGVWltZeMcC1BjC4GRYg=;
	b=XRECPNLAq+QX5Ekg99HNpAmywOIOFVGICAh6qJod5xUkuOo1kjAup3dDS9M1sRHCuwwV
	 mn8RBfSmU3HL/M8r/zX14YZJvVcu6v9EuidX7NSl+AmWLoSRrbCwTO/O1l3DpF1NrbOCK
	 OEt5uWm+D1drmJGiLFJ6DBg1+xE4YxNbQYQHOOogfqvOoBRrg1KSEFas83nNmP+FF8qMT
	 XwNfpvVtxcDFEhfiLiJKfgpe3OeEfbzJ3h1TPbR/yM5lfGhW+UvssDWhfKnGF06Ogs9XN
	 fTPPsz6Hskt+V6Ea3SqKhFRzdIokfaXirnjzbvdKsAxdladsQio5u/tqcrUmeG7dfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4JfXbUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801C0606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4JfXbUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066BC1F000DA;
	Fri, 18 Dec 2026 08:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582534;
	bh=4++gwxCvfGwdXfFYhy2aScPFGVWltZeMcC1BjC4GRYg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4JfXbUEQOYygjJJgTiZ5XLmJH0w3nvosdbMw8gJorUjLztJIMKCt3Fv+wCPBDJ0D
	 UXb8aau7acYWE80Vhlnv3REp88aW1QLbIwHRTSJON+/EM8+CQRDOa4MTHp4aO78mem
	 6NUeoRLSvrv7sWWneL05Ck5CHyvue5ooaBXCXQr4UAbr3EjUuU6eyB9k7xHmy5WMzK
	 sztV30sZAr37ZcilZ9coFA6kE1LUcKgTxPcfwDoAfGkd2iR/xHe+MP21mFzyP/X5u2
	 8+dYYviq9uaB9g4yFGw7x+iZr19UfKdA1FmMJedM4IE9AU19h+vYAF9SXFgCtWrxtp
	 IILHKazCCL79w==
Message-ID: <sashiko-outbox-276996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 0/6] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218080422.2282795-1-zenghongling@kylinos.cn>
References: <20261218080422.2282795-1-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 08:28:53 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-6: no issues found.
- Patch 1 ("ntfs: roll back the size update when the attribute l..."): 1
  potential issue (1 Low)
- Patch 2 ("ntfs: read initialized_size under size_lock in the i..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080422.2282=
795-1-zenghongling@kylinos.cn
