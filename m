Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132211;
	b=Nd74v3geacM0C4NkOBYxXO4/iU+EapPI3G1qwvgvIcn1ipr1Aa6cS03Fga650koYbUKU
	 ohTChc+JHdFFvJv9QKX2vDFO8TBsvzf1c+bysRQAhatfPA4mlMkz4iyUjresgyTwPs1LW
	 hQUP2Pfu8scMzcp3M2SCw23em8c4YbI8T0n1bM0HHt3KvYxtP5amRwVcWFt2fyzjb6UIg
	 augJbOUtRA2VOc/D06a7OVUtp/ihf4ke2mOycsfYqP4bXN/Y9afexws7Ub4exLpEsS7PZ
	 NcE3pVC78zqq6H4hkEjXfZydswMINnMHjex9EOCDysCNVHLNzM0b27/tUwjc4KSxm7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/0Jz02HGVRYLaZo4e0VPAvzHNtptzewe5wEeITluZtw=;
	b=CXR9kSpvsSzqkY3X7eFZntlueZTnAzLM0h2Y1P0VrCGUT8k0/tdW/S5KvbVtJEb/zdsU
	 RtgB2GyxKp3zjFtQjE05a1Gesn/lIqz6bZNQ9MlXaoelOmS8omKbLWq+yFGxC4Zw3vY29
	 35rGX+BHOIr135kVmODUQbTrMM8C2IYFAGU7TxoFtik2hnWhdySRfVuxyda/SXw86nGKk
	 TeTTP/e8IeyiEIaxqBlg9t1TH80cXQ/09xjFAtOBbAdb1RXY1ySAj7Ra9tWjYz1KcMERv
	 5eO3iKbybOQBMgovkQxCM5Anm9xf3qvK4vU/GAKGeJDdkHro/IiyAQnPle3ygGvNgJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzp4lxUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECB6606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 17:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzp4lxUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753251F000D9;
	Thu, 24 Dec 2026 17:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132211;
	bh=/0Jz02HGVRYLaZo4e0VPAvzHNtptzewe5wEeITluZtw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hzp4lxUtpDifkGQyU3Stj/DRW8qQBFK5d5sNNSkLRNdU76vOTJYi5P9/DHNRVl2ic
	 oEA9920ResRqhw+XVt4oCTQNirOzsBe7IzFfT83RsfkDNWkt0hOh5cKo9WbezjY9Bj
	 CzZyNm+8J+m2jVaK8WIlwA7nixbCPi8k4qhrygUOwJvF4k+EXRYNF9FgKKspSQrGWI
	 Y1a3Dq0EJQr7v1i18Pmp6ZddhFuglw59zWZCi+K3bCbItpDKPMZ35hUC253iT9zlyI
	 ms2gv6o3Qskspsg05TlpQDWq6Pus3nH0Wiw+fSiBZD05RioS1P61XyUgP7LuPJM1Gc
	 k3tcx/FCYZyzg==
Message-ID: <sashiko-outbox-287558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/10] ntfs: add large folio support for ordinary
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224163956.715504-1-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 17:10:11 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-4, 6, and 8: no issues found.
- Patch 5 ("ntfs: keep space for MFT growth during delayed alloc..."): 6
  potential issues (2 High, 4 Medium)
- Patch 7 ("ntfs: complete compressed reads at folio granularity"): 1
  potential issue (1 Medium)
- Patch 9 ("ntfs: invalidate the page cache before fallocate cha..."): 2
  potential issues (2 Medium)
- Patch 10 ("ntfs: enable large folios for ordinary files"): 1 potential
  issue (1 Critical)

Detailed reviews have been sent as separate replies to patches 5, 7, 9,
and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224163956.7155=
04-1-baolin.liu@linux.dev
