Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013439;
	b=jhvEe2p7Y6wj/3RjeiY3bioctnhxIDXYB6lHJBvBPBQbuD7tdx3PCh5LE4awocJYL1Nl
	 r3+80/EAQ4+STTGiozkXS2QGvOP7SadlvRNYjJsZE27lqTjbfRxoN0ImEeLfPtx+yah60
	 N64AHVWvRBSJqZx779OnnzOjgYIqopMXCptBGTwy/+XBtp7028IcDe1He7usZwcfBTbjp
	 4tezNAnn95cRnaLzFSXq3RkwBD1JZ2QiDf5ckeCHN13zbwqdZdh2Qs22xQWPVGHigpsxw
	 zzRLlsarqID0hZChz6Gij2D5iyOiAGk8kgRiPTFb7Ccdt6VFGlZAlIkKpX1b6jbAmqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iB3zbGHzLDG6Q5/ujd7BYpSKdkgRRIEHbIQrm6EZkwI=;
	b=2hN21yIz2D6fj6EsOWMBrZZSx694j6QG0KCLDpeqFEukMsd5N2j1+oTg/ght+g+zXa0M
	 zHODH28i6fL6BumMlXOwc8JHtAB/HYj5Ezph0DTIR65DkiAp/6bQ9B9zl2UNIgiwlA+Np
	 diaR0xlAqmVjE7govy0rmLQT4qQAE9Mfn3lV3muU9jUwRL9l/BMjpgiylvKE0sWZI9/6/
	 BD1lat+iR4Sm+tKDCQXyaJI2VSh9LaHCStCpYUyDheZJlaY0hiYP8c6Vgc2RzaQcwGYW7
	 ttNjjoznkzrq6jiI0yh7Fj0lEg0TaDov6x3WIaR5CsNNreHouE7vf4a2/eMhC4qSrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMROObDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BE5606A33E
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 18:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMROObDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8509A1F01563;
	Fri, 11 Dec 2026 18:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013438;
	bh=iB3zbGHzLDG6Q5/ujd7BYpSKdkgRRIEHbIQrm6EZkwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WMROObDMhPp9OkwORpQyoLgWUCSIeV8pALaHVhqUBjXUgmniJy2t/rRClCTQLa2kA
	 vSK1rBDnpUoiJ3gWk5PMdT+DXgeHMs4iywPf7hZVmVCjy2NjdLSh5Pmt78whHQo09S
	 NcVZJmpgKKar/s7wtbRyFN1Xe05x3ld8Ca5CIRH3lRpFFdZUSFAiJysj8oE1JFXWhE
	 m/s9FKREwQ44CbsfGJgByQW7QixsqZejIXl2QEJkPLssAQpskb4UJmHOPYlpwiRZ5v
	 cQ/YYl8Vu+8vPVZpdLi+RcZUiifrCgnGMxOYH+RN62cpHTt4am9b1WPbAWM7Gd490u
	 zE56bPe2Us7Sg==
Message-ID: <sashiko-outbox-264282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
References: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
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
Date: Fri, 11 Dec 2026 18:23:58 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 2-6: no issues found.
- Patch 1 ("ntfs: allocate and write a compression block run by run"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-co=
mpress-fix-v2-0-58a968045aa7@proton.me
