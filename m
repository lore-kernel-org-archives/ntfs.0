Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811813;
	b=PjwHB64Dme21GeGHX4mdk+RvzDFuaCcRpXJnDR+nfa1x/9DAJjBpwMAOKndf8P4jWmtC
	 T4WMNIYm32RERJn8jX1vp70tMi0MI/fFLcqa8QX1NlVm1EULYSE3LgGdZt5XsE4fXzeWT
	 vFqoJ7LHL2OXV+CIlUWWxptpa8XK6rrs0zZ59V41LuylkjAp0nOwGizlUUiiwyp0BMZ+R
	 Yj6Xm8JvvC/6u5GzHOPkpoOtpw0Gghwjfp6j1thPyYKEI8wjDoOVZdFJvoCIpXIXlS05Z
	 RlcZeUWKALLsVp6LEtCt5aDtrc/DeifPEAUa2RnlBF4CZRG7qMkcah03nBDOVfS/KKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811813;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PHr/1hFOSz0RBtE22adcSAfebXdLZYZBiiR4eGd1hDs=;
	b=V7yvU1DGdEQlo3Ns9lpc78n8dbHxHt33lPVeIef3X19++edP8pg/kDK9yzGA8INyoi/N
	 GmVJDf/ZY2gPFQdYb8EtMhizlC+NECBm1ux0RFSiPb8J5Kjh9BnioqVd7ksnRsWC0tRKK
	 of2U371GttLRcES3o7PQ2z1A9k1U85XXEDMPcsnTY40OpYeEgAAxpWjAfp2Jy8fRfIX7A
	 bUCmXO0rIz+qcoB5wLDhUVtHupEcpbp8gfs3p/xaniJ8cNzZGBxaDQeNUPpJgyxPCbUIp
	 D/Rn6o66HXl3o/+U9FU2pMgTWXEOh9ErWjyRaGZItdHObWFShtjrjHafQ5REX1Oy+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jWJXJ4xf;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0836606A333
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0836606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jWJXJ4xf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797811808; x=1798071008;
	bh=PHr/1hFOSz0RBtE22adcSAfebXdLZYZBiiR4eGd1hDs=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jWJXJ4xf7wvngwrNktp6X2UdkVZTG6Hk9gWDqw3M+b191NB1BvVVRLc2MCRmiGynQ
	 e4dTRatTkMc3siyXMZuZJxp4QLJ1s4q3fmsgr4tMZJxBIvjsjCTMuIpasPRg3n1FKB
	 lno9XkmJnvWgLPmpCzdPnq0HtlB6CSdmwVBNP7ObQPBZxR6/KMMypVNV13gw2U2jRO
	 QjV2gxLuFqcNgOxZAHRM1LNG9bM40OcO0cxHwILjT4ttji3lsZuheuiK0E5e/4ZrU0
	 EZXzjstFM1qJcjl7HCqc6iGA+xk9J99ebBWb7Sz4RfshDoSlPfZNB0wAu6tXNf1MBC
	 RcRTqz7W2Kj0w==
Date: Mon, 21 Dec 2026 00:10:05 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH] ntfs: zero the clusters fallocate() adds before the runlist shows them
Message-ID: <179781179813.3380454.6471133251084987057.b4-reply@b4>
In-Reply-To: <51f19aa9-bd06-43fa-85c7-4c7a66471f00@163.com>
References: <20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@proton.me> <51f19aa9-bd06-43fa-85c7-4c7a66471f00@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: de0d81c95962aa416142798c60f562cf39bdd52e
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thanks for checking. Yes, it needs patch 13 of the delalloc series,
as the notes under the --- line say, so it cannot go in first.

I will fold it into the next revision of that series as its last patch,
so the two cannot be applied out of order. Until then please treat this
one as part of the series.

Thanks,
Ernest

