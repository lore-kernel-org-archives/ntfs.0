Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045292;
	b=RJoXEu8LerPYM0aQRkkvlJUQn1aQ3bmKIfcYLuUcTS2Opf3T8WZYmfOIdCfiewc2BDL4
	 HH0uB6tO5wkRdqkvQ82jRzlTmiBymOBPvNrOJypC3lmzi/gcD1bojG31DBKc/n6gTi0Y6
	 rbUp8b0BEqhGl/DhjUaa+XoQ+bgyiVvvo+cDwK8Dg3GTiURYN995jsD/Ni35WO1faejjo
	 lDBaszsUeumsUA8yrP+ps7Pah1jYjDnAAsQOUJXzQh7ULCYGTFwM6kBq4wb7/MQ/lAvIn
	 syJ27eqFrgQqVGScRqDxeiqDrmQvVNzKyQBj1Y0ypgSrPEXI2bwlUtK2FcJsuJZQDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
	b=i6QxnU2+WNTrVdhSlWBlB9oFHlOhu/DdSpbJSNym+Y2jLezxbdt3WKGV3COr+bTPLRpc
	 wknDjjgVbpctrssDDbr5FISbnPNC5S15NfRzVGGbTdxqNs3zEVLtHdyyaGUKY6q3iLB/1
	 uU5DJVHIpJpCawycMCItyddt7a2NdWB17hHQEiqcO6dY1Axs6ufl/c7UJTdAw7hgXwKJe
	 SFhL3NEDujM8MaHV+wNMqn5hp6XQgR5IQKpF2vWp0Jw6rO19AbaGklevFx3TR5dBXd9zn
	 zcjTBxvQArNshp/vqZhbhsmxiXgqyecDGhC6HoWKQFeEGFrjCpvVNF6t8NQ8k7caepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrEQA35q;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C3606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrEQA35q
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so539536eec.0
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045291; x=1798650091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
        b=KrEQA35qj5FH+PDSetPcKxjp7+diEuXkPOXCsmHVQ1NVSaFLHd81uhAmxfkM7bf9ai
         DHwuYxk/Pj8xqgqalAvQe+87Gn1wPwldTtuK1Lm7+CmmHZPPu3eZU2yNKmREdrHYRvXE
         QyODHtvUYgS5gQBWG2IrOXZgdjRhfmZzZSXUAPNAIV2G1rMpPAr4dHK3wMEUHQdseDPx
         pX4/LrzbyBsA2bm5cJqMA334WnHGu8vSRSc/q4NaNnhi5uPHT+ez1+Sy3HOhaKXUpGFQ
         yJdMXTaF+LWcnBsdAgwLZUtvDObNCUff+EwMcXZDNcG2CjifN8NNyTY1+1zP+rxcSWzX
         MFiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045291; x=1798650091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBs8kME2s2Wd7nFiGIKvREilSezoxGIDF2NLXT3YWFs=;
        b=ZKrlyPt5GjfWdOmhm0+5o6TLpZyn6uG8GhOT6W+nNEBhdrXUFcIRLvRSWS4QGEiu/l
         UEMdkqbz9chnd/dISgFdh5Tp8vzCKWDolR980xBtTzJ4fR43rqenmTIi3r4pP17WiOAq
         CoYDYiCKnfvpdpOvAuKz1HKDUF6jPYfjoei+3G9KbbWarK4igBMDZaiS22O8r+MwN2fo
         T6oX4VVC7uNoagWQ08OD4yvYbZiz9k1vHTTCwzxZ+nsfZ21Djhl3hZeIK4OBAjbCEg7k
         0iubmPK7v942vihAVIbVal7fIUtNfT7WWB2vtx3kX7dCumNujRCmsq9YFjNfjH7hAczN
         rhwg==
X-Forwarded-Encrypted: i=1; AL+hErHOvIfz+8rqU8JDNsYo1HRrKnhe7NIHnan9Q/S+Bh39QpPIa77SbsjGbkBDGDcf/cc6R72m@lists.linux.dev
X-Gm-Message-State: AB4q+uFdx9fGS0ogpqdf9e+xIGxA9grz3kasP6EaUeTA1y2KE6V8m1LQ
	vbRc898uSJaYul8sD3WFCMxkdQoRN79Sk92+/JrjZmdq+xFINnjri3DZ
X-Gm-Gg: AZFdTZef+hFjwWZzpGDGTGExuHuQQzTcP6O/Nd60IfRh/STj5xj9mpMYpMHMpNBskHK
	iKlFWqFCnM44phDDmF0BpZMadTBy8vFMNP+CSOjN45T8zayg8PYMxfdd7cpFYhDplwoImqVBlFV
	240Qub1KQrkab3y+WpETezgu7GbK0BWjekMyCpvVLFCzENJy9hZ2+JU4VUlCVIzenTOJOLuFHmn
	K7YdfozKsBMyZDBbU4PTa72SYtsBcahacvSd5oZh6fQpOKzs5xoNh/jUHIrurZCw2y5xQLeZwnz
	cEzrKTHvUt+uvlGf9RdLYYT1m6y+T+BF5qEjtoCObkHbb08lPWQatT6fK9ePT+wlX6Eov6sbWS4
	TWJISmSd+djZmP4ffdiPv1V7Qk6OCxCweBPtX9ul2drb2pwkuSsM3sTb5KIrUAf4Z16Kh7Xqfru
	psRm/e1cdw/+7SjDwNasB7V8bOR5E9Y0QB6bIwGZIXpoVSixhL+lbynOYegWgFN+0GbZy8kUTf5
	IT8q6lYYyAK090CmktydDuoWd9fFlC/u+/PJVOUaW+8irybjOYo36zMUcc4jENGlP8+pbJdgkJD
	sLdlJEC1/AswxdKNnV9RRh/GDTNXQl8uqBIdfZKWY59omRsHumRhzsxeTuga+6rK9X+LhH+p183
	xdFfsZC+YDwP6IRU9GFfhuKVVxw7cQpWq/u6H
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr9031753eec.9.1798045290833;
        Wed, 23 Dec 2026 09:01:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm41661665c88.15.2026.12.23.09.01.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:30 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: check attribute header length before reading length
Date: Thu, 24 Dec 2026 01:01:26 +0800
Message-ID: <20261223170126.73790-1-zhuruofan.zrf@alibaba-inc.com>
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

do_next_attr_loop() only verifies that four bytes remain before reading
a->type, then unconditionally reads a->length at offset 4.  A malformed
attribute record with only four bytes left before bytes_in_use reaches
past the end of the resident MFT record and triggers a slab-out-of-bounds
read in ntfs_attr_lookup().

Require the full fixed attribute header (type and length) before reading
a->length, while keeping the existing early AT_END handling.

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

