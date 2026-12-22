Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946686;
	b=raOUAANl7cUGgduse0Gxm5u1yRaDdD/Seq7ZkeoUJr7xdcFJHEcq7AwJBsMu9lluSql0
	 c4PxFfD8hivLjIcsEqrdqqLWXAJQwhoNUf3DvnGd+eC0KEJtxZmNbZkD2qYWvHeX0CDu5
	 hOWqbBLR1YlXmwb8taoAxH+e6YVdp1pwz+IEyYgfny0PlQXl+FK2bfBWphI3lbAvLjxRp
	 6r3hfgl5U0LXxOD57Pp+m8UTZowF1/zzpaf8ynrw5LAL0ZCcWCFXq7jLkzkkpYn8vcKkI
	 kxEDW+kebb7thgSuBj8bcMCxeDDFX/63inVqTlMn0QPD98sMSWI4S/g5CLDhwonkH5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QQmyDCljwy3vViXzAnWqQn/Sw7z0XQDGoEgSNx5PJ5Q=;
	b=0txtYV0Btrnt9DoOQOPn1U0fWGWKmiwC6jtTiJQXFXZErimvDPTcSOlabvRl1emJBvdF
	 ASFXp+yKoOehszn187stFyDnC4EJmVLUetBOzmSwA3Hkgc9bYeFQ/jF9jla9sIpiXntSP
	 MjpshXjADKcduJovju5mORoNCWGeA+QmyhHWYaRFRxiyMOirhWUjOzRBVHcsbi2USVuBj
	 y6yJ88BPOt/R7tm0/APnoy5p8VN0XJSsYxFBCBfJNDxxCLwME6yVZIBqTArNw5BWCBFR1
	 fSBeL1FkBBhKMKEUAmW4/fowpmncZYq7sKf+AIZ1gzo0hmhjpOYHasz2qpD70qm4GDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7ksDAQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224A7606A680
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7ksDAQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6711F000DC;
	Tue, 22 Dec 2026 13:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946686;
	bh=QQmyDCljwy3vViXzAnWqQn/Sw7z0XQDGoEgSNx5PJ5Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K7ksDAQqPrJ/uRj8o1unZKE0piv6HxyPWf8gwPUwKd+BUPI1ntpVNtLOBqtmtLEyL
	 ZWfBi6GJNF0lZKti7jXaF+0ZiYiHOMwK5sa5HlVyfvU3TggVbmZuobS3MU5ex155cC
	 w5I6wL+iw5Sc36eAdoA8MPrTdKQ7Cmwjafxjki+Yf9ZY5gxN+8GuAXMqu0cCdbcHVe
	 GM6RW1/HyDTOmgcRadF71UeIhOUULaW+P3lNe5cPWnOqkBcEXBVSNh/LMdgab+IAV3
	 vqEeeicfRfSMA3aSyYHukd8M0/sn7tmCdaZGiO84XZKVn7/oQ95tdMVYFcFnW07aZw
	 cYxCOwoxL/t6w==
Message-ID: <sashiko-outbox-284406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/14] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:38:05 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 2, 5-8, and 12: no issues found.
- Patch 3 ("ntfs: reserve the clusters of a compression block be..."): 3
  potential issues (3 Medium)
- Patch 4 ("ntfs: allow index root resizes in compressed directo..."): 1
  potential issue (1 Medium)
- Patch 9 ("ntfs: keep the old compression block until the new o..."): 2
  potential issues (2 Medium)
- Patch 10 ("ntfs: restore the runlist when a hole punch cannot b..."):
  1 potential issue (1 Medium)
- Patch 11 ("ntfs: do not write uninitialized pages after a short..."):
  3 potential issues (1 High, 1 Medium, 1 Low)
- Patch 13 ("ntfs: zero what a compressed write leaves before it"): 2
  potential issues (2 Medium)
- Patch 14 ("ntfs: do not give a small compressed file 4 GiB of a..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 4,
9-11, 13, and 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me
