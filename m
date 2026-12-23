Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048742;
	b=GIfSfzlhznz4G7jpA7Mc12RC8eRhgPomnXHk4FLLHYHpK/ZSJ2ZfCSEhOypmwmKqo8/b
	 IVoM7QuAaAlXHBBL3KU6n2hHJPdUPdltRRz3vK6UJfRejPaFYWrAldF1ATTMfbhxqTMG9
	 WBKh19iZ3jddOf5kc+CWIOFw1ceCg9/9bj9IUVI1RP2iCmDfOimKwE0prndTf33vE9yzv
	 dYwXOzi7IVDI1N7lIvDyv4GFgOak5kOL4Y7fBSwtUzhgolqlVmZavUEK/se7Z3OErlBZi
	 grf/CdPdYBUdl+VVOmAKux6Ax00OvVHoeRFrRV0IR/bOYvoC+JAwZryteNLEyIAKwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
	b=m1FqVZrn2/WYNLFcrNDjlhYuRIKNm6o86UtaIWE1zMO4Hip8gBuC5famAd3DDy5RHud+
	 GEjMZkYbq4xOzwLmPuvecRdcHe5v9Fjy7A7qGHO+4DhUG1v2DhF0QDRIyrNnseqZILnXH
	 UXG21n7HCwBGfMAP1QTgH0YcE5nwAG6V9ScLf/De8nhHs2NdHnz+Sm2anawE/8+0/53gz
	 UwFO81GIjPKkvq6p9kbei6SpB97X2xjkhxJzjUrJ5sK3vG8cRj3bJHF9UvqVqW/xVYzp9
	 iDWG0juKeirmWpWoNkucG93buM1tOEMHId0E6gZUSCde6Ps86JOEqzNyUh+omH9vz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZeZ4ydp;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F7D606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZeZ4ydp
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1cd844d8719so285127c88.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 09:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048742; x=1798653542; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
        b=zZeZ4ydph3lT85JQQZ3Xzr0Yf0KGKpz8WWXmH9HoOf9lgI+ulKn7W0O5JE0NvhT+fX
         umSA5gZY9SQ59b9CZQVLfWRxt6D+AnEg30bPYrIgW1x82M521U0nfS1xvN7NwFmfFcut
         AI+Qk0JATB+UK2OZ7faAOmXB1df7nFjjIUpKF8MOJ10Fa0itU4VSPqStUJjwWLTeyEVD
         bIKmR/vpoeE+5iCFzuSml3Vnr0HNrCuc/cFFcmrcDHwIGy3dcfa+ZyiYjY4hmtmkJPo+
         sxjBxdoVqH9knvh+YxG8FQZ8pNHWZiQ05iPnuBMkZW3hKR3R3oGreQHdeXB9Upz0FDDU
         W3jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048742; x=1798653542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfQYSCjXr6LTtUUT4D5WSoUDp8mOedSKBKc/Og7+Tuo=;
        b=YIr41ftTTrg+4LG0SCvs6Edu+lzqCX5AmcJLlKQc5/j7D2Donqu93wThWrYDfsYnaa
         LMVtIS7YN5WSQU0odEeDouoYNQx2QgtEnIO9BVzRPgpAmqdIz5IIbE813n+dNnffu/FI
         CIdY4pDI+CinrbadzLaqv9/rTPxIJh17z2O6CVpcz+++zpIHsHCgnB09JAOhfM2M7Zxj
         eUBFrybY0xEVX98yK2yJ6FGiSxmlNxQtru7QY/m2txm4ejlPxbKc/dg3DCwhnFvWBErq
         wjZ4KGYNDSRfQ00jY5sx9qp2tX/lnqHOH2m+FDIb8Y1HDm2mKqZHfv12LdcFEJsBZ75Q
         yLFA==
X-Forwarded-Encrypted: i=1; AL+hErHHYkymYFJajnvqA8Re2Bt5508/I8S5SPTh32XmVUkmH2JUDoA+vvOEia7hLk6zfX/j1Kbt@lists.linux.dev
X-Gm-Message-State: AB4q+uEMvDLlx6JaUBczBh7gcc95arD8VDMN85i5e0vSnW4dW18UxtZS
	LwIkuYWSOKon+YMvRDNzoh2b71/JmoAi8+QrgF1R/wQ8ANGDvLh4XX/Q
X-Gm-Gg: AZFdTZeDjvrCn/NfTdmUOvL7sPN+/qH4Wqly62TkZh4Bb26bLw3HHezhAoty7myWLWO
	45AsMFp+Eo5d4p5iy5JkSStsPTXEJjLt+X/+WwVnWjP4MzLXSHBE4/B3eajqsYslz2cQ2u0CSim
	hUmDpglgL0vduJ8Im4ZFWpepYg/QUsWJuNHra+ZYrci6Whfegyef2MOpyCsjLDBr5+mD8jJQxSx
	fcALUfgXmADAg/v1HAqWd9WjOq7pg0qAX8JgwVOzvqUg12rG1/bnpDbcbHKg+NjTSoa+maZpaVS
	YGtbh+G8xF34+hydi5/Rp6w5lJtvTbUd4Kh2hs24VWWagSGNHzIuFOSfsAOMIqJ8g6D2hRVSEyr
	zpcVbEUDMM/rTUH2+I2dky5ylBfeR7UzZgQXuUb0e8NaSOw0NuGrb4uOKTAtfvTo21rkpefnjHO
	zjqTBISrqSxIgjv5j24k48nu3NZDXwdNGcnntc5eHABUXxK6ZvtLd13o2rLOn5nNy5Lk87++t8j
	5tS8RlFdqCX5lLNG4vA+pz5MEIpfXqzt7f+s7o6lvxp3bLXG1nBHG06kVA/N6TbNoNH3GJ9mUwq
	CqMlH++IjLcSYYdPnQ4RenN8cEwaJxqbT51CcxEraT+z+D9QVfvB1I5KV/3O19DOaPXBQH1o9Sh
	DmuZU1XWlI6eiKRruJrNAg06dF/gBdUv7TMKB
X-Received: by 2002:a05:7023:c9cc:20b0:1b7:72bd:c9b8 with SMTP id a92af1059eb24-1c9b2109cc6mr5631418c88.4.1798048741601;
        Wed, 23 Dec 2026 09:59:01 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm42125543c88.13.2026.12.23.09.59.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:01 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: check attribute header length before reading length
Date: Thu, 24 Dec 2026 01:58:56 +0800
Message-ID: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The do_next_attr_loop label in ntfs_external_attr_find() only verifies
that four bytes remain before reading a->type, then unconditionally
reads a->length at offset 4.  A malformed attribute record with only
four bytes left before bytes_in_use reaches past the end of the
resident MFT record and triggers a slab-out-of-bounds read in
ntfs_external_attr_find().

Require the full fixed attribute header (type and length) before reading
a->length, while keeping the existing early AT_END handling.

Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/attrib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc..97840cc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1469,6 +1469,9 @@ do_next_attr_loop:
 		if (mft_free_len >= sizeof(a->type) && a->type == AT_END)
 			continue;
 
+		if (mft_free_len < sizeof(a->type) + sizeof(a->length))
+			break;
+
 		attr_len = le32_to_cpu(a->length);
 		if (!attr_len ||
 		    attr_len < offsetof(struct attr_record, data.resident.reserved) +
-- 
2.50.1 (Apple Git-155)

