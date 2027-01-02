Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851746;
	b=oVBmsy2pVTTOPSpb2pUaRXD7bcgdYY2ihAEk0kLDDHid21KlUPQYw4zK7i/7KNgqwwis
	 2+ufvdHHGZjPYL+N+4YId1Coh16D9jHLyPXKEcsDWqdg6aqo0y9Fz0dv1AHKNvkxSVuPr
	 IKf/mtJsn3/S4cSXkac56Uik2IKa0k9AOQXXiTridpsxTOfVaHlikh/EkaHdksYrQAStt
	 2CjOS2Xbz9CmCNtjrbUOu1BIgG97wmpJIP6K9gKZZ8ql96+WiOPN+7KmwtonWOrAwKBgs
	 Q8jvA1WiFjnSNwBde8WIu+oqvL8kI4JruszfAG4yIpLLbf8Co5M+HOFHR1NBss9mCwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851746;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=VZOLO3wtVESFV7/0fF7UoBk6P3Pt/acPrhA9LG62s7c=;
	b=QlkvwgfC8r4X6TslB9QrAhw3YRhWITP0VB9KKNROz/zSugNNuTaYyOOkH2RrvlUuY2WK
	 2M5RVfNLTOBsBJjT93DqVe7o6UyP7BSxeBdd4x8JYGTd/YjdYcCt/5Q+nYkeVSm4HBOeI
	 TKqTG1EraYD9hQpmJgrqdWyW9aEv6ezhQiV8REmpSldg+whcEHI5FkcN4JStQ9CR5GLBz
	 TPmK2psqbt7UD/ksB77L0+DgSJsmunkPUS5Lp+s4ckFJskivwSdtlNFAi45cK+V6v1kPr
	 lstSNJjiOLgJImJiMojvrhn48EzC5NjAXuAJKrLDUdIs6OC75PmRGb8VcACYlwSBfCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6SjJLZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D390D606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 01:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6SjJLZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7800B1F000CA
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 01:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798851746;
	bh=VZOLO3wtVESFV7/0fF7UoBk6P3Pt/acPrhA9LG62s7c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T6SjJLZDswafuJZ9WJUnab9dDWhD0Nn+tGpZXxE71+6jXv7z8YjrsqxD4kVpVN9OV
	 Qov7gZI3a/AA2UzyR0LkMDNRx6DlF0WxT1kE/buf8WTXAK0VwgZ2NBAtyjFWn56LuD
	 UbKvmOaEhrQItm+YKFgURvVelnbdrEXYq1pYGWYOAGdZtwNwM4fmJL6t7FQN1F1K+Q
	 BK8ANWURtz+DxuFaTRhhCDccc1DruMbud17CoNmWdIq4uK/clXO2/Ggfb5BlWE936L
	 hanNtb3Mt9JXQj9RviJfwaAYyZEWEj2ckjwOKt7Vjd0m2Cywzyd2a9iwn4We0uZTZP
	 Xqgb7Q9LvkSEQ==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598afac7ebso1136495966b.1
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 17:02:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4ryqjWXhsdUMsiN8Uh0iuNom9Cna/CHLm38fQksK6kDe/Up/f6gxLLZDaFs50GJzBVHKz@lists.linux.dev
X-Gm-Message-State: AB4q+uFMfudtTTrVsebZkfJmjfysV0M0fRm2k7M4znDcIIP4PnovNHs4
	9WFJ60nqgTgrv9rgUEsBvbCbzgCxMfjtCCTn9Ni81ClcO5BdnlvUS0f8U11wJ/wOcW7EuNY5Mr6
	AJLvVIcpZyoBpc3JY3RgPC9mucUqemXA=
X-Received: by 2002:a17:907:3e02:b0:c42:5363:38dc with SMTP id
 a640c23a62f3a-c59ea8111b4mr1816791466b.25.1798851745211; Fri, 01 Jan 2027
 17:02:25 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
 <20270101103427.3388463-2-baolin.liu@linux.dev> <0af04237-dcf4-4202-bcdb-a08fff810b61@linux.dev>
In-Reply-To: <0af04237-dcf4-4202-bcdb-a08fff810b61@linux.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 2 Jan 2027 10:02:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9LtaGsEB1wHxbsFrOemKO2is6Yyc56Uu6Ra1DreWL3sA@mail.gmail.com>
X-Gm-Features: Aa3M54oaIo9rYL_uppCNAy7PBtxhzO5TaNfG4tBodGZaS1h0msZbrdo2bOfv37I
Message-ID: <CAKYAXd9LtaGsEB1wHxbsFrOemKO2is6Yyc56Uu6Ra1DreWL3sA@mail.gmail.com>
Subject: Re: [PATCH v6 01/10] ntfs: read compression units without the block
 device page cache
To: "baolin.liu@linux.dev" <baolin.liu@linux.dev>
Cc: hyc.lee@gmail.com, Ernest Borowski <ernest.borowski.git@proton.me>, ntfs@lists.linux.dev, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

> Hi Namjae and Hyunchul,
>     Ernest's "compressed write fixes" series
> (https://lore.kernel.org/all/20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me/)
> says one of its reproducers needs 01/10 of this large folio series and
> asks to be taken together with it; the Sashiko comment on its 12/16 is
> about stale pages in the block device page cache as well.
>     My 01/10,"ntfs: read compression units without the block device page
> cache",
> stands alone: it has its own Fixes: tag and no open Sashiko comment,
> applies and builds on ntfs-next 8f2594c03330 by itself, and does not
> conflict with the compressed write fixes series in either order.
>     If the review of my 01/10 finds nothing, could it go into ntfs-next
> first,
> before the rest of this large folio series and before the compressed
> write fixes series?
Done. Thanks!
