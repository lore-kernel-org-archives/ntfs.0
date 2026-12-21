Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887287;
	b=Zy6CgWyS1aeIlNkwT1tGZF4lHNUgHOmAWqYp3gMP0iIij+uvmYfGpwKAI0ikjF8j/OZD
	 etorplUm7ClgYrNpyktqAy98HditeF2pTPps5ik1I0jgGwbYOGFf9P+H9A5+MBhdd3Xvy
	 31cZYjBQ1/FnY2cfDHhYnYbaoTDkzaJFYjllv18pEAMxrVlDU2jkr/13+L4F04oJAZ6FQ
	 6oy3f1AVmtD4G6JzvIAejyHUJcrV4G5wqFDCNgrru+/ceTygu6utNASbGHJ8p3rI56vhz
	 8731t+Pkz9QEAN/JDPksGfFM3cYbvGmB52jqGW7xbuNAB1ysAwBtF5X8uEL3qn2PKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3JzEzAhFRH2D5p22EP1ytIZhpzOOKfePPCN2K7s7+c4=;
	b=k8lx7uflqU2JcHHvlcZa/WtykQ8E9gJgM217Fr0JyG4NpjMjMlujCc7oi0ZpUnHMl1EZ
	 8OGPNaRPSwd+O0oVKATRihCUsvPe7liou5CZ9CbueCE50PcllxR4i6H9J+vsy7o33nCLo
	 q0zP5ukUczPPD0DVjM87XHnmDiZDhfYZibpqIFNHyJcbRR0vLUqINvQVxoYLP3P2jhvVE
	 5h9MqFdssyOyc8rxgThx6qkhY+JiIw9Mf059g3yUv9+XG5SLc5yyM1ImJ7gAv4Djx8o/6
	 3D93Amy6WV8ovvhCr04JnoTUKRs+rSdEShMy3cz8n3h77/x64nXoMZZRweaXoC2pH9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRM6EQ3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E581C606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 21:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRM6EQ3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B016A1F000D9;
	Mon, 21 Dec 2026 21:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887286;
	bh=3JzEzAhFRH2D5p22EP1ytIZhpzOOKfePPCN2K7s7+c4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRM6EQ3fNYqc6RKGJQJ/AOSKBhtf2VbP71ZsHChK9wD/6NOJPvrRPvJmMmHPq9TPM
	 CP0ST/r7tifooFizcbK1fuSIqYTI7BJwlYq4bJfgXp4ErP4PFrFulSNHMzAPJS54mg
	 q7HmgsO5DwKUL8bh4+xxPlslIuXflYax2yiLyfnwrSJM1vBgaakrvz3LJRtzfMdA66
	 0vUR0c1D6wqP2iNZLXoY45G0qpN0f0SYh6JDsKjYLUkpXXmzEbp00B/7MUNctcxFO0
	 F96O6ImdQhbE9RKagCfrnNwkUStX8ichvtbKjM4BzjTixN5aUxKeK+d2Pav+CSd9iS
	 xynKU/PNMUmSQ==
Message-ID: <sashiko-outbox-283321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/5] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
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
Date: Mon, 21 Dec 2026 21:08:06 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("ntfs: do not hold mrec_lock while readdir copies nam..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v5-0-208eacbbb9fa@proton.me
