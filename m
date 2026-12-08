Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730961;
	b=is7pWV8f1YAnvuwGsTUh13qmwTRQRaYd4eZtZkqSG9u8oyEblUmMSz1IWOIBQPB+napo
	 bP4iKsSN6uSNgS2rLFhWkFUA4p6U12QfE3Mve4uw99RtXu42t7R0U5u2q1Fj2GzyHMdas
	 OHcqKou29zcTelewwda8fHClDgQYqbaVE7zdv66sG245m1X4kSPrBzXvyefVFtZhIhBE8
	 SfNIK8u7xdX7u1zmuC3xNmN3x4sPM+u1jdJxkAK2c72SNd9z9lUlSOOyUem7yNZI/Ywav
	 OH5p6ehe9MBaEPz+tjJ2kK6gISUGgF7Fu52gyP1d/8HDIHAnX2vuX/fQ0AeoFuCw00w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730961;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GIVe0+LqZ6DtlP9skaw2hdAzGeRczXMOb497mUh8eNw=;
	b=VfwSU7IdxNdhpp4Sxuc7E2Br/SHhFZCtY6MJO0qqtAl6s/3KzWf2tFaC1JjjBfhL1dFJ
	 KCSmmnblyrkf4e6L06lLCZdS3Zn4M20iAchijiSNFPv2N/XarbQjvXnPDe4X5FxA/AKTm
	 YcGpTxOj0BjVFQmWkEWauVUv0R9tzgodlOqkAvhDhS00mwcCqOUKjsm43oCmCzyFt82D0
	 zuBVvu2R/4vRKZPG3RAHHOTtrrUqOgThQrhzaq2qicvvwZk2iYpsYHNXPIOJWFUOM8ZqE
	 VIYoRp1Ov6LyTF3/FysL4U7xursTSfaWGAjF7Qv2GxIJi5IDQA56hDDH2fd7FVpDWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gbYNQbmT;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895F9606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 11:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 895F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gbYNQbmT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796730958; x=1796990158;
	bh=GIVe0+LqZ6DtlP9skaw2hdAzGeRczXMOb497mUh8eNw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gbYNQbmT/UYdpP7Vf1oyXrFHCG/3YaYExUBilPaPa9cMudbi1bMk+9zIiJ4jD3S+O
	 /qYsdv0NCk61IgyiTQTEGX7bAmxoClSmYhPCSlgkg7vfzZrWCgvQOmtEFyva2tyW57
	 5edUoIILvQ6MXapHmSt7rHKipfd5ZjQLkZOj9c+uStABfJPqh0muOKO6jbq9AVC5G3
	 243QplFKaHSpIeCHD3WdRDQczGIz7IBI8+jDY0w7DQMsF0d7Y61UXv9FSozFQLWuX4
	 M7Y/oo58TxnsbMGQznm4zl9Qj3+UEoIytMHhqTlQgDbhNuki3xDbVyy9NpyHBKen4C
	 XF4JKsuQ5pOVQ==
Date: Tue, 08 Dec 2026 11:55:52 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: write new sizes before freeing clusters when shrinking
Message-ID: <179673094470.3313857.7785109108206959620.b4-reply@b4>
In-Reply-To: <c9f4b22b-ac16-48d0-b390-483e58615483@163.com>
References: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me> <c9f4b22b-ac16-48d0-b390-483e58615483@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 71cac2412a9762528f775b728ec16318358cdd74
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

Thanks for the review. In v2, the failed lookup is logged with
ntfs_error(), but the shrink still returns 0. By that point the new
sizes are written and the clusters past the new size are freed, so the
truncate itself has succeeded. Only the optional step of making the
empty attribute resident is skipped, and the attribute stays valid as a
non-resident one. Returning an error here would make the caller report
a failed truncate even though the file size has already changed.

v2 also addresses two comments from the automated review of v1:

- The shrink now never raises the data and initialized sizes, only
  lowers them.
- On error, ntfs_attr_truncate_i_locked() sets the attribute inode size
  to the data size in the record, as ntfs_setattr_size() does.

Thanks,
Ernest

