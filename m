Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693860;
	b=k8EkZSk0bo7WwHkzQWcWMqc5AOdaJuDx5oFJzOH0RfK4BdJQpaTuFl5YdHTRFqPKXQze
	 Lpcspn5m4v8kmNpAnNTaGYZeHZy/ILIPKzonX+JVnPQYB2TQxnE+66dZjhSfWK7LmYatI
	 mN4rPIa4QzT02CBHDr1sfYYU2EEO9gC96lgesM3f7PE+IoRPxhOqP+/vNwpZoo1jC3mJh
	 zU5X2LMwX/8LToq3HR/6/mrz6BrSEF950y4CA+wQTDQ+H8sXH4B37ONJElJGKYuQXgs7B
	 M8Z0gNvT6JuFvClE8tP84Ota/4jKWp8foUrhMZSSC0F4JH/+BsYi7S5r4yIpoQ0nbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693860;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NLyo0ukSxw+KFuEdll3HL1SDVTizL91jXw3C/r5xbIM=;
	b=TfIwDA7OF2zjwM3DfYgLF7iih+bcVDf1oiQ0bh7bo4hVRz1YF+zUTUnXaVJ4G977erjg
	 qYEmcaFszpQ5fTfDlruh43QOq2PXrp8BA1uovyX/2IXLXa0HEiJtTD1wX2P8IXWB3YYWL
	 6xi3oEOfD6w5diIdqnm70ommYdABi3dVyMdWowVvKPYA6KLpDkzleoSczyvFLp0FqZCzE
	 xQLUzhSsVXP86lkq0qfhaEdJlyQ4/uZKp5h8OaXkUP0nBDo2J8PGLKAzCkAZ+x8LZvgNi
	 Z+V1fcjnvATSgA7GL90oEc6EKzsj/3NHKMwWLNCg+XUJHop41sP8R3FTXTzwVMfI0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERNQEoUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C69606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 01:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERNQEoUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70CA51F0092B;
	Tue,  8 Dec 2026 01:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693859;
	bh=NLyo0ukSxw+KFuEdll3HL1SDVTizL91jXw3C/r5xbIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ERNQEoUqPM36c+3stPteZ5LZthkm8Wn9J0QtXaYkv5W4M7/A4/1sPGgnbLYrL3gwV
	 SSyysdZd315Pq0dexpb4qN8k5QVnhdASYBR22M8CdSIKX5vUyU4qqvIyjAg9Mzu1BP
	 O0aPMfMlYRzJM19lwfDqmFVuics0EkPNxSx9jOL+PZT1TgoSapMDk67Ziona+4Gtow
	 1toZ1qNHzOSPiCldJgcPLXg4Hn7OLjVh/t6XhPuU6eF44XiGPZ473bUJyZNxrHilr8
	 q+yU7qdfQVtqPMhdrl6wM9fN4f+P5z5fu3ampkaIyPrRVNO5fQNTo8h23BQFJLCu8K
	 0v4v+yu5Wk9IA==
Message-ID: <sashiko-outbox-255527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: reject update sequence arrays ending at the
 record boundary
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: ntfs@lists.linux.dev
In-Reply-To: <179653694340.214440.17561939068271018302@skku.edu>
References: <179653694340.214440.17561939068271018302@skku.edu>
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
Date: Tue, 08 Dec 2026 01:37:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: commit message contradicts usa_ofs record-boundary check
  in diff
--

commit 26c6b178e1f5b6e0c2ed2db32e345a56c4d42b13
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

> ntfs: reject update sequence arrays ending at the record boundary
>
> post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, then
> accept an update sequence array whose last element ends exactly at the
> record boundary. Their loops advance the USA pointer before each access, =
so
> the final read or write starts at the first byte beyond the record.
>
> Reject the equality case in both paths so every update sequence entry
> starts within the record.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Suggested-by: Baolin Liu <liubaolin12138@163.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

[Severity: Low]
Does the subject and first sentence contradict what the check actually
rejects?

Because usa_count is already decremented by 1 in both functions,
usa_ofs + (usa_count * 2) is the start of the last 2-byte entry, not its
end.  The rejected equality case is an array whose final entry starts at the
record boundary and extends 2 bytes past it, as the second sentence notes.

An array whose last element actually ends at the record boundary (for
example usa_ofs 1018 with on-disk usa_count 3 in a 1024-byte record) gives
1022 < 1024 and is still accepted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179653694340.214440=
.17561939068271018302@skku.edu?part=3D1
