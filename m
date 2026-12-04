Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361215;
	b=Y318jhfZZGTkpOCDxEn3qXr4PgMaYjQfd/hD9F91+NDNFc2qaWVKUP0Cg//q2WwGKtww
	 Jaw/qAXxTlcWPaWu3fTdjmU45CJjA32qV0H43Ce1Nh/YCMHxuRaV2xuWghRwr2hnq5UM7
	 SMQQ916MHDYKKu/HWpJ3FfOFGydO9jraGq64PXyzlRgkd2zIXWbqC5CxXBgvV5RWmdNau
	 wMJird+HKXhpiJJCN4REi3z7ZLb+MeHgwRLWyC/+kNs9Vo/iWTYQ0GMZ2aBHMPj+7OVY4
	 Bg35qpux0FSKWaRnJfLoQJ1lypnlvj02mkQbV7zh/nj0xuxmE7s5P/jRjpTOiBtskCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361215;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N64tsLXwieFBgEdXbU3johoGc83d10fMbtGheGthne4=;
	b=AXQ9Z5LAttAfYOq2S+HugnkuQn3HZzfW9PwwA6Nk1saoILObLJ/3OCm/t0gbKVJAI2UZ
	 y4+UkHY1bbiKOwxKHviUTpTUMabjKKgFN90ZSwhSRSxKTkkl6E32W4J8R5K2Pw4Qoi5ub
	 Foz74QA6l0e2+l7E4uL4nD5/81HhsTr4vLP88X+PyZVi1ruz5c2cXonhg/IKXlUNL20GU
	 ZSVMYcwWi5w96Iu1Qp4XlH46ZU1CE5omn3IZT21KFC/Z9SoP5bDeCtrNQUCw3VcV6aJwc
	 909DKJGWOC/Ww6278Gxt3Z6wdg7JNbPkQUt8DuG0vZNJ5NSLfsKQu9ufDvana6RXBvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Mcz05uJB;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=J4K2pKGj;
	arc=none smtp.remote-ip=125.209.209.79
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D42E606A322
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 05:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D42E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Mcz05uJB;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=J4K2pKGj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796361212;
	bh=Yq4zrff83pKGXnl6bn6tO5qDDp83OOhglodJWbxEnEU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Mcz05uJBTljeBbzeIOAdOeUZfx5+K2lqXDV88zmjA798JsmmX5XVQZrBpmBvOijqA
	 mVOnULWLmDIKEBMckoL21GaTJerqoSkXa/gumZ8k2DUz8Z8k6UFL+uygv80GtbZ1X5
	 0gFfBQolXEbC9Mz25hHjHNREBkeYqGqEqKAK3ebhHbdDId0IEg0LLL/u5k5slT1tG3
	 ZoQ+oNWAcDJ8iQ3jaLYUBxfAWFc0eKrqLAYiJbM7067gq8h1qKj9As93NojlJWFe/8
	 RTsOxi8Qz9Pxlcriag1AMatgHMPMI9ab9wtVDst9G1YOdVRgICgxZh4ki3SeTcA88M
	 8+WoEjyoEgiDw==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id -sDYoe13TWCOPxD4HrIP4w
  for <ntfs@lists.linux.dev>;
  Fri, 04 Dec 2026 05:13:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796361212; bh=Yq4zrff83pKGXnl6bn6tO5qDDp83OOhglodJWbxEnEU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=J4K2pKGjJ3QgA4KA2Z78P8wLWi8B0tOJavF7GNZ/cmBauL8p4Yts9pykm2GcCokJb
	 yR1WIV+gz4IrdmdLOIUH00a99Y7ChWWmcslKvlghzgeqc3NPuGEc/Kqo+wn6WRmdGA
	 dXfyQSwIUKOcHMhwVPoPmPCOEZuZW1/8+Y4y9rmHG32lC8+OaNlqCjuDsl6eTwgFdY
	 pg45XU8QgdaRTQ97CYmLHA14A4XrVcu1SHRkQSa9BPgAmwuTxjXYalQ7TqDJ7dYhLZ
	 TclWPXr/Kp/ZGZpkjcldC45wRd9wXZgeQQPF9sKuavMuVw5Ve56ba1Kk6RyUgCJwOx
	 Gb9khtt2kTn7Q==
X-Session-ID: aFF90UX1SyGZaBtZ--v2Ng
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YqYZKqMlFqJZ+HmZKx2/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id aFF90UX1SyGZaBtZ--v2Ng
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:13:32 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
Subject: [PATCH] ntfs: reject update sequence arrays ending at the record boundary
Date: Fri,  4 Dec 2026 14:13:31 +0900
Message-ID: <179634588249.811561.2216961267966619066@skku.edu>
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

post_read_mst_fixup() decrements usa_count, then accepts an update sequence
array whose last element ends exactly at the record boundary.  The restore
loop advances the USA pointer before each access, so its final read starts
at the first byte beyond the record:

  BUG: KASAN: slab-out-of-bounds in post_read_mst_fixup
  Read of size 2 at addr ff11000013f98c00
  Call Trace:
   post_read_mst_fixup (fs/ntfs/mst.c:87)
   map_mft_record_folio (fs/ntfs/mft.c:159)
   ntfs_read_locked_inode (fs/ntfs/inode.c:794)
   ntfs_fill_super
     (fs/ntfs/super.c:1114 fs/ntfs/super.c:1742 fs/ntfs/super.c:2818)

Reject the equality case so every update sequence entry starts within the
record.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 fs/ntfs/mst.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/mst.c b/fs/ntfs/mst.c
index cc6363413449..9d659ab45cc3 100644
--- a/fs/ntfs/mst.c
+++ b/fs/ntfs/mst.c
@@ -37,7 +37,7 @@ int post_read_mst_fixup(struct ntfs_record *b, const u32 size)
 	usa_count = le16_to_cpu(b->usa_count) - 1;
 	/* Size and alignment checks. */
 	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
-	    usa_ofs + (usa_count * 2) > size ||
+	    usa_ofs + (usa_count * 2) >= size ||
 	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
 		return 0;
 	/* Position of usn in update sequence array. */
-- 
2.43.0

