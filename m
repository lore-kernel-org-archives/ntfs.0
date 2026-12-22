Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973834;
	b=bgSAbE3RWns3IMA4wRXSqiCd79uRKYgaDYzO5TtZeQlWZdSWrwBzAtOxi2lQLNv/SmzP
	 SqsfnrGUtLMbe/gKlm02Ip54XtxRdk+dh0mxCHZZLlu37IWEcSU0qtwyfgTERLnLV92es
	 2LWd+Yip4vfoIZscfRl6GXuSVnBsBtxvSkuuQ+deBC1gvaQym0AkvNC2Eic59sNrFCyPB
	 1kj5lh18LAtXN3+SFVaMMF8y6ek2UCP9a6pUq/qIDsnDywlOexd6ixgp04MPbN08ZRUqR
	 4l6p7OTVYYL/oLtA/3SXh8Qg+l2bLKTfkldknE1+QxVd/5k42BggY4+wooZzSygxGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973834;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mnUB71COwhcWMqDCa2QG+yS9Fu1UPbIQfQci66d8kx0=;
	b=zMvJ9RG3fJCHoes/G/PaX5huPRJ38D/89qGRXQRJLRq0OKt2hc82d54dRSzWNHy4vgKD
	 cT6QDHsyczASR2ryAu+/5STCu+IynQE0SdxNgEoKpm0wmEaHHsIyYE/TyXeO8K+u202Y+
	 XCKKLrjJRFyICqxpsfBImWtlWy19r4cMORYrk92RH0ZRvIRgEMsvs9D/Bv29nlmJPkmeR
	 eb2fD1Ibfrin6kCg+9oWSw6SHLmBGIgYnf/Iu5cQ9W+amhk2rY36e4zg+hqMbnuLq5Rbn
	 +TnE7/lZmV/db7ernpLLl6VCeNCCejg2o301bMpBGrzSdb5LvC+GetsoZ1B9gXohjpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="gSb7/Fdn";
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5921860A2623
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 21:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5921860A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gSb7/Fdn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797973830; x=1798233030;
	bh=mnUB71COwhcWMqDCa2QG+yS9Fu1UPbIQfQci66d8kx0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gSb7/Fdn8IzFyq7ZUamIuitGdVYWZeWfm6U8ttooci+Dibj48XZ93OEOGRBKGSnjn
	 yrPkbrg9oHemFjGXw4iYXIlEYG5ylCAwasMFVom20ZCBjmLnp0jm10OUwWtNV0XVpv
	 wrYfvn8OqMKRJLYSV2jnhoWbDqlNxD3YlHYiGS6M9svks3Vg3W3pEZ4KKOZy31z/14
	 LqpZacR/K6REZ4//QMygJhGwu27ox0/pXX7MKxqkcyYR1oIgz/9rMGAWdkdhNuhdf7
	 KrBLHOeUky2FYrHzIiSA0ozglsJZIhZISB1RuRrnPKWKTq+cQRr5YvZL4h6/E59FN9
	 MxL6bgBuYIf8A==
Date: Tue, 22 Dec 2026 21:10:23 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale data fixes
Message-ID: <179797381131.281937.1222912242866376422.b4-reply@b4>
In-Reply-To: <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me> <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 14a1fc3be27007aac14223a19efe77cce197debb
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

Sorry about that. I wanted to fix the issues that the Sashiko bot
reported, and sent a new version after each of its reviews. From now
on I will collect the comments and leave at least a few days between
versions.

