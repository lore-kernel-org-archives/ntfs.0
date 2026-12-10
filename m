Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937497;
	b=MzBsHK42c21JWobJF+BEZOJUh+YTi2LU6992XNSQgCQpRMDBvmU5+KyIR+jQXvoSeIpg
	 7y231uINjn+Nb4hTE67xw4QNg857+Yw1ak5ympEd3hKWanjV52WG0rm8bscim+xz7QprM
	 ewT0H3P8KkHKgcwXXOpYnc6MnkOlkaGOA7s2OYaGzNbrvxwTi1MR2dyg0yd6v4H1c91sW
	 3M+5xjrVIQS2/zJgnx9futvtqOJ+jIS4tFZaLITW6B7S2IcsSv9lvhFDjqafWk+F+PyCe
	 BsgNTLCTgve2C81jju3741CVkbsDXWDNmfr08zl1fWekXOeIbbMxz81wXsumSrhceqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zglEtMPruQHIZ7jlw7nyXwpTWrnZG4piZWJJUXQ6X70=;
	b=ctHSE0AhGpMjVswd+0hvWS3PqHMf8Q5RasRtSJrYs5tiSmxNSdbQSs5llwInGN2j1Ac9
	 Ef71jtmkCgVMq4la1A31gUv+6T3lXT3c3cNvRvpFObhk1Y7sOzzkTV7dJA0P9CFwD4R7D
	 T+AwbZ6ipVhGvyUDZmG50n70GFMEmHMJTOsCEay15MRb5xTskeFXT9KAwq6XPLs/u6cIN
	 irikxSYAcXk4kLcODLR6UQkHSAO83LWPuYmmZrYs9kHRZ1SAjCcSYjvxBq0RKNjjSSR4c
	 HaVGxeDusn2OpGsjlv9mz4ZQo+bDaGU4GBpa7JdQX/QLytVoBbSsqTsnkgzL8vjw++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YfIG/vh5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8F2606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 21:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfIG/vh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CEFE1F00936;
	Thu, 10 Dec 2026 21:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937496;
	bh=zglEtMPruQHIZ7jlw7nyXwpTWrnZG4piZWJJUXQ6X70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YfIG/vh5iClczX7weyp9jdgmji2MyeigZHVq0ZBcO+gci6WaF3Edvzt7bJkR1Qwh6
	 E2QGeJTIF4C3qYpI62DOojz7wNWXxu4UhIPszKm9oN1DfvBNFMLa2I7K7x6RZtaAXT
	 MIoQl0cOi28Ob745vfyvr4gBpoWPvHkQII5Sioden1ZbzQ7phwS0L896F0a/zBS5aR
	 mZIY5BpzJGi404M41hX9qI3CI5GDc+Fk7VisVsLv3jeMBg3m6rSQlZPKyTVlU2wO+E
	 Qs39g+Jrl/xrGaSvWsNA81cYxnc7Mq3T66va0OF878gUPlT/rEuktjeMbBh9QgpbXX
	 CRVtlcdC/GCYQ==
Message-ID: <sashiko-outbox-262081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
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
Date: Thu, 10 Dec 2026 21:18:16 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 2, 4, and 5: no issues found.
- Patch 3 ("ntfs: read pages past the initialized size of a comp..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-ntfs-co=
mpress-fix-v1-0-e47c6b90a93d@proton.me
