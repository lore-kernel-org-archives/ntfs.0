Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616538;
	b=gjaHX+Q5IC/+usEW0GRmV5+hiVGCQkaUcCq6EvmQMrMXVaEqSpRuXmNjwdZS7pCSrW+1
	 pVmAqYhf5P2Nog3WC0s3Ou0zAxDFEdznLwCIHuqRszqwe0hhzNwvQ0rhX6fGxw0YxDPxJ
	 jWO+zRtdNEVuQ7DiOwMyFpaZSWrQ5HWWtyu8Wa0MHni/Izabp3dcXiyf1xk2dI17rNNy8
	 waEAptXpB9z0+khEY+1P2kN9vmNznDMPFmeWYhL1FrXRgUeOyxZH6mvIvAVinBJi28vu2
	 4G8LGNHdewTfzob6lDFuRg46fXVlXg/u6iy3mz+J4jfHaQDc/OvdRomzxDlwT//byLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616538;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=41YRcX1LSxqWNMGOtr+JubP3k4tqgqhldcqR+uPGj3Y=;
	b=JgiaqWdpGyWC2KBFoWQ26RsxlH6xzgpAJ2kVVbnlg/2+lrXNFW2gyossEGqK57LHhpcb
	 DooC5XVExerp8M4I0aWE2S+Qlo6dUoafMPN5i+3smHubRopXMuAT2NoKstVofq0Q9H1Mk
	 5o+jagphsaaG7mD8SPhnLMupjVL100+bah/2/GvmWDXH7xkpy/mV3ZzAPv7r1gzwUe0UZ
	 hXLDSH44iHrLBz8WDzRoc++YQ7BK7YyXOsL8IFaRYb4I5Cw7xX+XcJG21J5RnnoRMNG9P
	 n2G4tYdcTHeluJP5RW2mNhnVcTvnaUYrCaXgWEsaSOZcxT5heBjbpS/EmgqjKIQLScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqfULltL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8512606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 07:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqfULltL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8315C1F000DA;
	Wed, 30 Dec 2026 07:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616538;
	bh=41YRcX1LSxqWNMGOtr+JubP3k4tqgqhldcqR+uPGj3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cqfULltLS4Z34T6sXTCZ0r+2NSrwgZhXd/TWC+QrTh3yqtUtu/0uuj8t+u4Fhx5hu
	 2+5oRdUtR6xgAv+90rwjAWQtOlrDGNKL7Sq63P70uxvLsCWt2N8toUBCNhcnbZsPnq
	 HsnHCcFzFrkqmexF54gpI1xrWol3oRd7iNuFi1C/Gmom6rvivixBCMrTFutwD1hhDA
	 dvNNOK5AiaZW5ppGNWikoC+tc/CquLJzk4I5eiLJ9Jy7jjl6Z85xrs/xd+SEUpwDDC
	 sqOoRqqBtM8SEfB2IxkDMxu2F8VJYUkGrGg60/TdkRTsUgCM/4P5HiDmMx8CdJQ+eO
	 s0HXADErZ3K6A==
Message-ID: <sashiko-outbox-292439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] ntfs: refresh stale mappings after a runlist
 change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230071430.3255566-1-zenghongling@kylinos.cn>
References: <20261230071430.3255566-1-zenghongling@kylinos.cn>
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
Date: Wed, 30 Dec 2026 07:42:18 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("ntfs: don't reuse a cached writeback mapping after a..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230071430.3255=
566-1-zenghongling@kylinos.cn
