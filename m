Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029235;
	b=2drFXotx6h3jH9bQfGI2c4jlyO7QITNV9zB47ebzVZpd4EiRq8jFTwDy2D2epEKqMDwF
	 3gW5StVAkKZZdRX0W23YUWGNYZr1u1l/JI1ssBfXtt0zR0wHkbjgErLkM1hcBBKm7DTfR
	 ljGtTJBKZPdwQb31VfySSJFfi+QFdVt4/hmE09k6OsCeM5M8F2AusatxaX3j4sXCHw0Vd
	 DeC8qwZabuVuXN0TfpO95DOjO9gxa/aVX6JU+L3tq3lvSMey/KpZBqMDMAiLFmghBTE94
	 M+kS8EDUoy6fa8acvj4ca8PaMmiGkiWf8f2/T1WZcRvlForTnn5zjjLF6mk50a47gEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BF5NoweexXQF9hV9AZ8lfHqPJpZTw9m9HWyk9f8S168=;
	b=3h0GwL01WA9G7ZSVt/CTScGtXQ+A/kewQZrHkPObaLAw6uHNf6QZtn315Kvm4p1WOMGw
	 tp06eu4zv5obCirLePXCtbleCeuGSgYaQ21u4lUgnMKLkhWeQlICEj3ciwUBIxpAP6HKd
	 tPHeINR13FFLv2Zy1RILmNmDD7kbCS1FY7xRUy0M09HXHyCe+BBIoV/WdlDj8UEaNrYNa
	 s47ngl4zd2XAjioqeVTDvw/8sekJJqdHFei63MweLfB3Bc+eB7vt/1FjN6CGcKDdq7NKu
	 9v8MgeibqLqSt5iuB+I0S/jccupNrcvRzBrjmVkXNm0ZRxh+b496R30Fp4V5A+my/Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzc9w9CO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88060606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzc9w9CO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FE81F01562;
	Fri, 11 Dec 2026 22:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029235;
	bh=BF5NoweexXQF9hV9AZ8lfHqPJpZTw9m9HWyk9f8S168=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzc9w9COTje/VOvdVyehQWnRtjjp/J6PobfFYt/MbKs95UFYeIL1pQ7shiIwCkz1r
	 8CZFwoBht1k311WreXzo7fn3kVsz76dktUTrjLZ5npjQ8fIzr07fgIt99vkZu50u7W
	 eMFvHM9rdiOu627vZYNDC4GYIzjzN3GIrYA1swxuSC1TL652G6hV7qrXguuLvB9XHj
	 IpEM5j2V8HjERt0/eMDtrKX9mLZuMPLwASXotFc4GwPhb7Ww4ekkkGhSmSHmkNNhwc
	 MaG+M08GgoCQZCSJQigLyunz3elYjXD1h8BqTYmpcXb4Th2qjxQz8w0T+oROw++ftH
	 dP0GYcDrAYygw==
Message-ID: <sashiko-outbox-264697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/18] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:47:14 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 1-5, 7, 12, and 15: no issues found.
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 1
  potential issue (1 Medium)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 2
  potential issues (2 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 10 ("ntfs: zero the rest of a new cluster after a short b..."):
  2 potential issues (2 High)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  5 potential issues (1 High, 4 Medium)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  3 potential issues (3 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  2 potential issues (1 High, 1 Medium)
- Patch 18 ("ntfs: check and reserve free clusters in one step"): 3
  potential issues (1 High, 1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 6, 8-11,
13, 14, and 16-18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me
