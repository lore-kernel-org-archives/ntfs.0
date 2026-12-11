Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998957;
	b=j/kYsdAqvh/HdBA/0Fb7V3rSagKpiGk0cMD6N8D4c9Wpd5SnyWqGhpjQpMLIyIVszDGA
	 3Oc+N8L5EdL+nEGmtLGEVA5NQU2HO+BphUQEj1du4GWtbMftf2YBBvy0bWMmEzOSRrQdX
	 88ndvSyzpQNiI/TaiMvG33cu3w3utTt2yZ4y3X0AkYMnqAyE1+Utk6YLnY7zjLuAn4hnh
	 f0VJRtZo0hP322es7Sn7/7t7wCak4TZyIeF9OVwknzn1plxjXHQ7v5Dr3cOdeYVhMdq8E
	 g4HyBQjU74lptmWxBsABTHDFG3E/SpaTzVr+WYMvw6tLdBklxQzn5Eu3oQPnjdWZrug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
	b=FwZaLG5q8Da2R1P80NYIsCYLMIuPMA6ecCRPpLeyBIEUEduFoPPhz6zG3wYhzXdbzWI8
	 TYgPV1LoUAptvQs5yxiNCx3VE3ERZxdty8FH/Yy+22spdJO+BEN7n/hwv0q2maW4JKkvC
	 DRL0jVB6CKvtCsHaGBJ1BV3gWMoSKLX1hl2L5/3IE5kwW2JbdI9ZiqfPX8obh7nDNjOJ9
	 HdsXiMonrusm3tTNtdj+bP9sWM8IaQJXaik76aeWoxlUjeRjDCENmR0jAsCxjPoiVzFYD
	 Zoy+FhwOGg+Zo1v8pejHxlbfLbmEXs6j0espK4Hr1KCGO6W4SRy1rXjPPHMbA1lmpIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBTF4nIQ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CFA606A331
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 14:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CFA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBTF4nIQ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so946947c88.0
        for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 06:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998956; x=1797603756; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
        b=GBTF4nIQrOZGNXGTBFvC6bBnVpYVZMyPQTSQwaLiKGMQ2uKxHTWzWBqIxnYSGy5ZwA
         viS3UJFtpNJddcR6NKIVQsuX5CM5Xok9/h9K2h6DrGP0n6koAqX3lQDCG3gitikQWxN8
         lrxRcYSq7Q7o8yjhBnCMi5nZy4LEESwYWkRzgfUREgfvdTkOa8pDkmyIxaUU4UnuAzhm
         Sc7Ygfve9qR3IWI8cbP7n2zK3RZs7w1WLqdLAVxI3PIDMIEZqRz/iLjDA/kZKlnB5KDE
         CaWzXaXK66W1ntEnFjgK4X5KC3vKTUAKZjfRmdS4nMt+h6U6ARFfky4jx1xX+XV9RO/p
         CHeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998956; x=1797603756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
        b=MKPcP/JfQ5uhxIpD4pDApWFTQfodRGWQz3NPa0754+SeZZKpI4TC29g1kR5N2JJtIF
         O2DpKIk0zbz9atI6kKUVh67/npgiACzqW/e3DKhZIEXmUQiYn6UD/SPz8t//qAOly6Xi
         Vdn1Aw69qGm9v//mzEqJWuVZkSrP57xfSoTNYaIguf+QKPOOigqjk2WABL1iMuJYz61A
         HmZkbdphJcwwOSjxgb9+OUTmdxVemDBtFZbGaS+LYhZ66xqX8SgMCfTC7LFMHcWmepOM
         9XNoxKSOvx/hsV50Wp40mdKd6pTPltztXPb12U96Eh1GxbfAUaV/5JflC5b2rlP03BfO
         FMrw==
X-Forwarded-Encrypted: i=1; AL+hErGvqlGyv5LShwGVpovs77n0Ug+I9DxijRb3MLLQFX4eJGX6KxJj8FqmXQYN8yIFTT2PQZu2@lists.linux.dev
X-Gm-Message-State: APuU4Z+535GzohKk6YjI9NUpm/kQ0xLPyForIQNpcJNLiyR0isZu4ybU
	IRa8SjGibYyEyJ8UTctYYs1L2hjQNx7t28pyOkgGXyDB9DPQp9E3+7pT
X-Gm-Gg: AZFdTZcd1x2mx232mAVq+xcxm45ZoV6yjwVHaHW6GWz3ew11NReCHULO6g38Vqa5z5B
	nTfGdPAxmc9ImxvqsVseiUcZECWMmrigs37fwtWIFpm7Q9wyIH2T8/c1O89M9oYBSlepFftwT9t
	VuF4pZk5x7BFu/knhoBiU6QEJu7hRxtdbFhMwQcDPp9nFcgw73tH9cooCmun4kxzPjzmDIiSbL9
	dRs6+KGqlgPX416v9qx4wZ7SniAIdANWmfUDXnFJMPaFKJxqCrhDrz/5EAhx5wfbpkwOJ3oh6Qs
	STMni4lWLpQtC9E0L/GU51zWl1sMcAB8vurc6IbTUtidKzQdRpz8M2M6PD/tT+0CcOToTQknaoX
	yuaU9xgR9v2TpbK8NFOVJna9nzz9S427bBaNLWrwfwg+4X0+aLWRgDEb2eIRTQj7o/VOfA/7kZi
	p8l/WeRdcPoOpmIHLLQ+ymoa4KHvpq9qrbZ9B10M+ZrWNrA+WkGRPGeIDGZg9l1SXK0FjvuO3tb
	3S1r5NllqLUsEG47KLzLmr3No1N3gsC0Kc8oOr63QU2FcVQ2zEV4xaXILvkP/7JZlp0ZS13q+PJ
	DnUqaysyuXP5eMS3ZYwPp8vbWCmeES8W2/mi+dnVS2u7f5QO9OveCfZea25wyn618eA+Thv8KWS
	WWSBjnquUFT39I6SOQQhDqAw=
X-Received: by 2002:a05:701a:cc91:20b0:1b6:137f:e2d3 with SMTP id a92af1059eb24-1b614e0f49dmr2326194c88.41.1796998956320;
        Fri, 11 Dec 2026 06:22:36 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm6235615c88.9.2026.12.11.06.22.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:36 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: reload the extent inode array after retaking extent_lock
Date: Fri, 11 Dec 2026 11:22:32 -0300
Message-Id: <20261211142232.51609-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
extent_nis under extent_lock, drops the lock to allocate and map a new
extent inode, and then retakes the lock to check whether another task
attached the same extent in the meantime. That check still walks the
extent_nis pointer read before the lock was dropped, up to the current
nr_extents.

If another task attached extents in between, the array may have been
reallocated and the old one freed with kvfree(), or it may not have
existed at all when nr_extents was 0, so the loop reads freed memory or
dereferences NULL.

Reload the array pointer after retaking the lock.

Found by code review; build-tested only, not runtime-tested.

Fixes: 115380f9a2f9 ("ntfs: update mft operations")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs/mft.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index d2852fc68838c..6721e107e7efb 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -350,6 +350,8 @@ struct mft_record *map_extent_mft_record(struct ntfs_inode *base_ni, u64 mref,
 	}
 
 	mutex_lock(&base_ni->extent_lock);
+	/* The array may have been (re)allocated while the lock was dropped. */
+	extent_nis = base_ni->ext.extent_ntfs_inos;
 	for (i = 0; i < base_ni->nr_extents; i++) {
 		if (mft_no == extent_nis[i]->mft_no) {
 			mutex_unlock(&base_ni->extent_lock);
-- 
2.39.5 (Apple Git-154)

