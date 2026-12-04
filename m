Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363726;
	b=Tf/ETBn2BImdzopCvDsylydYgp484lonIoa18R1fBOPAueTqFmKGh9Grj8R+AV8Tt/iW
	 V414Zuzb7YC00fl3wJkOZJqexWUldB+v+JHINFQA7t44Qkruyo/NvQUFABV/zk1yApZDE
	 lJaPbDBx9Kkt10DJoJtjnWBh4Gg2zQxXxEQ+4pw55iVmyx1HeW8awFew/vdaPSUlhkS0/
	 MY9RWdtQXGpRZ8dmKxY0ZQY9SmVTkr7+5dkg9kHOHGaXiKbiX+mXBYDRohweK1rmeczSC
	 lbPUwTz0YzyTffGnpJ6FWfXkuxlCLEBen7WBEg7nkXLBkh7bAajKTdr5Rw+gcRU0HXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B2QWwhUvgp92ZhNp74xeT5Lo07vkTT37BZPF1t+a5A8=;
	b=KvnaPGagS1cfJRfiZr+OKI8BXNqmuf/Xoc3A90ZjKHpdDQ9VWxLUpMg8UB6ao4P22P77
	 rMWgXdHoCkb+AKUAIkIYyZPBRpSfia1KcyPe0xsyOGvX2/md5Ej2uVWlNkdWb1VsB9/8u
	 dfpc7tUJqE0hdWrwVbzJ9l+GApageixhuCooGnk0UVVKTXirjTICcSdFHb3vCWCus/AUN
	 9P23EgHTPtDxaJEUN0nn8N0v7XkTGQjz4rd19Qkx3JlZS22YALqwZ9CQbOLUFpWM9K88J
	 H7N33zWDv8y51fFeu8w/gijVgZG7XDpMtfX7ta5R3rM9Kaut6AH+N0FguPJ3xu+zrpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ytrXC9Wa;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE9D606A32C
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 05:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ytrXC9Wa
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0414c1062so4076675ad.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 21:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363725; x=1796968525; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2QWwhUvgp92ZhNp74xeT5Lo07vkTT37BZPF1t+a5A8=;
        b=ytrXC9Wa2xkrbjDzOyOw2CyMKLP/VJzhE1O6V84OTbTel1SsMntQgUZsjBOBaaATiz
         tbztvbE2Zkt6qgGxKsMaqysv9C3rmCIGTq5xUGrg41yrsPpuvnhC82U1CxN9TlVNlqwG
         IlzO2oRYYCs+HO5P0Sh4oeRoxN/6sEjCs0/zrcuezar3uPq+Al9+9C6CfmNqinpmF8Dm
         eKy3Xbzu1hc+/qTUhaiiaUjh8uro4t5Yhf9Tn5kfa5Bc9MgIBarSaf6MFTGoWIUMsXme
         aLT4JxDNrTE+uUHqml6TcgsJvE89ThigYOc/YQBpFoJNykR4mEMV+KhhFAUKEG0NkmB/
         yTpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363725; x=1796968525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2QWwhUvgp92ZhNp74xeT5Lo07vkTT37BZPF1t+a5A8=;
        b=G95JSiYlYHUKGFGoaq3UZc74rJltSlvmJ8BF2w1IIITRB+Resn9oIH12KgDwP9i2D2
         o6vlTFskx+yCaqxS8d1wDL2jwr7nrzvtQT+uZE82s2YexNGShYhFK9tDAPk/KBhXzpsO
         ZdWtxr6641iU6WvFcA+RS74QD+2dgRYl4fSVBU0A2KZxCuyS6MEYnbNeEESlvP40NjvW
         mSuhwufv6v99AfY3ViMAf8F8GN7gtGcN2/fNieENXILp96QEyNGJobjo1ZOTQr+0UYs2
         OiHcStqFxi+aUGYowKeEYKYaHm2RQTgPIhfV+YD289mwK8mofUX/fAdJR0vrE10f5PMA
         H5Rg==
X-Forwarded-Encrypted: i=1; AL+hErFjPIJoF263USj+OGgCMKIXfJCSaqEF8UOk5nxgKXlgwfszlnrosVm/XAC68Ro4XqajVTgn@lists.linux.dev
X-Gm-Message-State: APuU4Z/+Y38mz/fhugvYlysj4SqrVPgw9/LBom0di+9Na0+1NP1xFTT6
	/fD5/reJCjHbaLAqOn9qIxNfn4UXn4IT/TDfG9nnbmaTarG2nGBkCz1z
X-Gm-Gg: AZFdTZcW6g507/tr8sEWe2j0z8KcZO6oFdLTIBFH74tnlov3XzMBbVA1Aft1BhhvgA3
	ukCyDDZD0DGlTgo7iGrcGq3CSiNgdkkfhbpbinnv1A6zONaskH+iE/5Hd9uc6ffSAfsfmvp8Fci
	WoPV8qDlcmGzK+au5lV1BdVP+mt10pbs1S79P+u4uU73+ARMxzq8YWib4F3A2LXYjQG4/4HiKPw
	LdWDsDtHnt8lk0E1/VNYIjvyvC8KLitIrNkSTkPHNSUg8wM854eMM6qj0tC72cvlM89RGROpKRZ
	F/+/0I51Kwzt6eEX4eyWZ836uQuQKFpNZtVOEkamA4ia6JX20qjUopiJ6R9Euy4B/s/0aFb3pK/
	+0YZ+addg2QPWUOV0gbxHWqDUC9MZZp4VggfvjXX4wjLbBKuVJ+VqKvqymE8kdV6ywxboeSF6zJ
	qvd+Db7qCxRFcmXvT50ndAyUW/unUCqK9tbzhrnrlInbC99tBz/FsEFK7nJkShalcFeTZRAwfzy
	a1kJppFH+bkjnCF5V7DFTUqPX3JjtiQ1ENWNxXLmoHONVJPlFNpiDfyRpz8OCCtx3HpBCJprfAP
	9BFnwBq4s45y9winIOTw+Y0bgGaeuHjRgKleaAdpi2C9Vs3J994pI8D3yJVQQj1E80YJIKc=
X-Received: by 2002:a17:90b:514d:b0:3ad:4a8b:c6fd with SMTP id 98e67ed59e1d1-3b5e064cab3mr775667a91.28.1796363725179;
        Thu, 03 Dec 2026 21:55:25 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm2094802a91.4.2026.12.03.21.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:55:24 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] ntfs: zero hole-filled pages above initialized_size
Date: Fri,  4 Dec 2026 14:54:41 +0900
Message-ID: <20261204055442.3619912-3-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The sparse, hole-filled full-page path is the only page completion path
that never calls handle_bounds_compressed_page().

The omission is exposed when cb_size < PAGE_SIZE: an earlier compression
block in the same page can fill bytes above initialized_size, and a
following sparse block then completes the page and marks it Uptodate.
With initialized_size < i_size, those bytes surface as live data instead
of zeros when the page is read back.

Call handle_bounds_compressed_page() on the sparse path as well, so
that bytes above initialized_size are zeroed before the completed page
is marked Uptodate.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index eb2538b4c713..b3fb72761c6b 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -709,6 +709,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 			page = pages[cur_page];
 			if (page) {
 				memzero_page(page, cur_ofs, PAGE_SIZE - cur_ofs);
+				handle_bounds_compressed_page(page, i_size,
+							      initialized_size);
 				SetPageUptodate(page);
 				unlock_page(page);
 				if (cur_page == xpage)
-- 
2.43.0

