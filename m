Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275846;
	b=ZyC0Ju0rCGPOH2HACz/lNVNF6DWbHv08WZI1zy1cLqJCnQedJgYcU6nRDWjiEj2m2M/D
	 YZv2Y3n3L9LkLc1B98Yk/pvZO3ezMedSzfvQgzzJy6GQ+3d04UtLBHGqD0sA1/k55fFEy
	 JTON04o08BS4LrrPtESS7Grk2WIzqQAEer7s9Q5Z0ja/4O9P1BhMTYLdgCc4Gjp5Z8kam
	 yOVUgr7SL730vpzIZ4AfcXJwSD29Rh3mN/6K/i54yvNpV6SCVCYllHKLV7459TochLoZG
	 pypXOKa7Yet9GxX9yJS0qwCC6D0QlQ2+xODAglcdVAdNPGtTOnsO5pbdDxXsMbcES1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uqgm9kMd2r2H165jOta/DUXSepbp9/S7BhvdwbSrh9g=;
	b=w2x/8m+HnLipt7EFaSX/TXc8msFQLlOqGGT/UyVB4GC8j0FfIVqJ30Vslbvh6HZCTXSH
	 SmsPhKG1fHMrJcmQgCTPdcj9Hw4WpjAZBOtJxrDIpt/D48S4aQNu+Fm9EYM0NnS9Wi4Gf
	 hGjWGXagM6cwWAc8DS//qi3ZhgPT07+mWJo3QeCEd8dSGzmi5ZkD6MbbPr36T/CwadqTp
	 rcRH0ZGUPBZ8tmdztwe6Zp6ApEqnXWtdnkmaRKec+Bh6ekcqKBPKIkxOKxLYdP33O0O05
	 EeQs1cjVxmrRndFIPVmj5qqE4poox1cRqp0sVdKQO1iXVe/z7Bw4mH34UEaYhe7Ga5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9nnRor0;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75ACA606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 05:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75ACA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9nnRor0
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05b465cd1so38579275ad.3
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 21:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275846; x=1796880646; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqgm9kMd2r2H165jOta/DUXSepbp9/S7BhvdwbSrh9g=;
        b=W9nnRor0G98WbKkr1MS9qRzG9IRqYjhsU1RYCbhPrAn5TNkVibZBtK6zs6jJFEaxdg
         4UAtJXb/lOtHiwxvKV5MregRjRko+YaJZZEJL6ifdhi9s+qFEGajAthYGx09vZwrHaYs
         WteMW+MFPPI3y9hj4i4iAToWoC/ZaNH2ho2YSAZrO0be3WrcDTX8+2koKL8WWo85UYNP
         NqisPx0kFvhaVfgUTuZieddN0LbOt7sR2YV/ci+xrpMTLypXTGX/ztA0c14bPk6Tjjp0
         yhQsJ5LgR0ANWjw39b1DYyDPnw9bNA+AUV9TjqWTHMte5f+Gpw5yJyogYCNKAKT5NJVn
         yRKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275846; x=1796880646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqgm9kMd2r2H165jOta/DUXSepbp9/S7BhvdwbSrh9g=;
        b=cZAMK6MJtYbziiDfuV8EiQLaiJnIWB1tvHOdHwWHrc40/LLlW/BOnjP/zZqTZLNSLM
         a4gfdEKmYiuHYzEGvWsK8FRbom2aiLAjViITMlMeLJk7/A0CgCuKZBcMhM4E8g4M8ZUJ
         3Lr5gtIj6+kZ+M1mE741HjsQ/Ikd7rGheVScd8Wn1rzQUPArEFd7LKpgqN7pUzHxO5mZ
         9QfaLW18BHms7OP5BoMQHRrYuVnjZZH7B5rbJ3sxVlHiLLMib5MRg6Ugbjjo/6DUoh+y
         2akkhtVfNlY+u/qrniNj3YsmusaDMn7vCDBk/x2Kd8PNOgBfUqlBW6LUKOaK4sS9aLqU
         wN3w==
X-Forwarded-Encrypted: i=1; AL+hErEoq+Xbkbymfe9nJoq786cjLlMN3EaX2bFo4esqkfc8595M+vaeEPbF13MDIyIu2F7k6BJe@lists.linux.dev
X-Gm-Message-State: APuU4Z8aTfTmoN/NwqAPN7hV1jY61yo4Sk5TkvFK8fJRwdZTMC2zACl1
	KWF85lLqIQfb0zLjpnALfv6h62QrUEqTNvYHtCurmq/oU24jRQsmB0Qt
X-Gm-Gg: AZFdTZc4A/v8c5iCpSJAHnxCrNwXU6Y9ABlYjyZBWZfh5ng4KyglROfsaldl0N3tkZx
	PLoJFuoTVMzyv+D9BnJirLMLplXeEHxLgDVxkTR6W+lXegVObou++myUOQh2qfjJ/28RtWh7Ywl
	zTr+eo/J60ik6D9M5mcFZ/1BTnSqvnKNlBHFI4hZDBvoSctxI93c1XDQRHRo3BSkYD3lVtcuvwT
	up4d8aentFLDRRb3Kmam0g8eLDf56X7V7qTftX5KCndw/8rQ9uwMJcqfHf3KUTt8RP49b9zNl2B
	1t3Yxf5plBOdoFjM0HHd1rZwO7wntaf+MhHxXKyMxXZGG4M2qESZq9lf77eYl0CTHMjSLHckWJd
	XeHLL+NKZsTezTtZfPzKsuWzm5v2kYijPnzI8a9UbeK3eR4RzQGBz/Ee5tGQakAg4nhYmNsbC5Q
	0bEGGAhtWhHhoS0ClJ6JDySOL0boT4gBSGOULoBr/cLS7vPBy/EV4KkjLJWwARXqeWphbtGQUAp
	XzADUcm1wMpnGwfuXf1oa3jbom5r6MBzi5axVq5L/IBgQatImKLj25sjHL9z1sMOuFQnNp4Ur12
	1DbKPf4fHfWYLYtE+DaeCXiNBFlLrWXZvYs=
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr427842215ad.14.1796275845640;
        Wed, 02 Dec 2026 21:30:45 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm205731015ad.34.2026.12.02.21.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:30:44 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ntfs: fix premature page completion for sub-page compression blocks
Date: Thu,  3 Dec 2026 14:30:08 +0900
Message-ID: <20261203053010.1836576-2-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053010.1836576-1-hyc.lee@gmail.com>
References: <20261203053010.1836576-1-hyc.lee@gmail.com>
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

With a compression block smaller than a page, cb_max_page is already
zero when the sparse and uncompressed paths decrement it to exclude
the partial end page, and the wrap makes the unsigned loop process
the whole page: pages are completed early or stale buffer contents
are copied into the page cache, so later blocks lose their output.
Only decrement cb_max_page when a full page precedes the partial one.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index d08abde85f58..1ebe1fe478f2 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -696,7 +696,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 		ntfs_debug("Found sparse compression block.");
 		/* We can sleep from now on, so we drop lock. */
 		mutex_unlock(&ntfs_cb_lock);
-		if (cb_max_ofs)
+		/* cb_max_page can already be zero when the cb is smaller than a page. */
+		if (cb_max_ofs && cb_max_page)
 			cb_max_page--;
 		for (; cur_page < cb_max_page; cur_page++) {
 			page = pages[cur_page];
@@ -734,7 +735,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 
 		ntfs_debug("Found uncompressed compression block.");
 		/* Uncompressed cb, copy it to the destination pages. */
-		if (cb_max_ofs)
+		/* See the sparse cb case above for the cb_max_page guard. */
+		if (cb_max_ofs && cb_max_page)
 			cb_max_page--;
 		/* First stage: copy data into destination pages. */
 		for (; cur_page < cb_max_page; cur_page++) {
-- 
2.43.0

