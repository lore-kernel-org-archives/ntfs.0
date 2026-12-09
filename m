Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820765;
	b=WakNSx5MLt8Hkx1rnwG2QtC1qtivZ4PT49r9QHsKZxy50R4O5VJRjLco8nMtkzTzg138
	 cm9MPWTLTe38BD9ILxAVZGLy+pQ9YLoS+AqC+D3dlbKJLeNBnX8QQmbAtKU42F/21pGPt
	 7gFeBs6bBok0nfkAvM7u2TwXRZOST79Z+IlRuouto1pE1MdNr0vrA47dTWHWx4NQyMlvT
	 upCF8NjLTw10oPDriSqPNl/ryReSmRcws3tMZsmQ9+osf2gatPQbfMb8jsX35nDPiQgrH
	 ytxO5B2ue+qrEj0jGczZr0iLhUhaIrOqA8wMfhru49WuE+StW/X1Lk1wqZcbKQC9g8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820765;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b27wPu9X56iCii4BFnPkyowQpKHfLUw+S86zVqNVSgY=;
	b=hqUh+1E36TCDEWe2k1JFAAiFGMSncuZ+xkPw6V2Izci7KcB7CLShr+yGEqeG8RT+yaCP
	 OAorqxscTtRNSklN5cGnjS5CltbRhjeszBmp/sqVVOVGokDUGOY0FS/9Vs4n3El2AIGTQ
	 JIqOOZV3qVZUHOsH/58TNeByJKgnZMAsmz66rlgf8ba6KsE55lcFI6SEjBDAh3PJI3QF3
	 NrAbG3eGDC1iqxi963qdVtvRAwUgo4s4kU/oHMXPhWI1Wj5aprvuBRlmm6cNBnoal35gH
	 OJeqTK5YKtFAKd41/Yc7TpRbu4xrSmfWZpwg3zKg8KGoo8t/0CzMmZp6Unf1cxHis0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=MuGR8kPc;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xp8GegK1;
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEBB606A686
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 12:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BEBB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=MuGR8kPc;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=xp8GegK1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796820748;
	bh=gfjoPjQ0ggjBTPSy4H4FFkm/loLvDgrSnGYunrFI4Cc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MuGR8kPcR7vnd816StjUWXve0eKHo9wgxvqDpX+k08yZhDX6JrgzDGGml6V2WKI4y
	 c6t5MQRN2YM2Rt6Gczo7pJQHeAesGaO3i/EDKu3pjWFOxPm2TbjKCsvQNH1Z4WH63w
	 BrTEWKVeFDg/IDH557NQzpQ54MmmFU6TPDlzfdodFmY1dzbjwPD81gByFRJu0GqL0e
	 5D+ng0cvK0+MLzq6GCI/ZCBrLgisbEsC9dQZBSk5Hdtpb5n1Yb8aTtNGEtP3G/aMMb
	 GxWF2PjX01HiLOmuJ2DH7+XNHw3gzeXl81By+ADURQ7RWzecJdkotI+MWiChqmC64s
	 6CE/itNWdBjQw==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id FootnBA5ToC50LHJApveGQ
  for <ntfs@lists.linux.dev>;
  Wed, 09 Dec 2026 12:52:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796820748; bh=gfjoPjQ0ggjBTPSy4H4FFkm/loLvDgrSnGYunrFI4Cc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xp8GegK1ZSqmbz2MKgzFq+m8FuuHUSxtFPyLhBDHArIQk2QrOzmZ+qksnfZcIbdIS
	 5TiSlsRwfA4XqwvXYXGrkbOpEeCnFxhzygwflfBab7iq+mkdVOyGH5ZfAV7WmEBfkp
	 SHS4nazfNndOFGxnJJ+QJHTJ2NWHJ15x5rBVJK9CPoGop1ysxiorWfzfn4s5fVK48B
	 iAQB+Z0euhLYoXHjWOu2gXVmEdGge9i9mHPDbQsLiRgpIOXeazyxjhWNQdQVbeoqxg
	 mWyn+fy1by55zS+wwY0HtcKHhttI58TPGT0vif1x4zi1Prm2tDFPv8+AcmKS1fyDPB
	 vaBMIJQvoR0cw==
X-Session-ID: 5NdT8MObSh+jhVzniShXyw
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: zdY/FqMlFqJZ+Hm/FAK/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 5NdT8MObSh+jhVzniShXyw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 09 Dec 2026 12:52:28 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev
Subject: [PATCH v3] ntfs: reject update sequence arrays that extend past the record
Date: Wed,  9 Dec 2026 21:52:27 +0900
Message-ID: <179679050829.1673912.5214935279609549711@skku.edu>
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

post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, so
usa_ofs + usa_count * 2 is the offset of the last update sequence entry.
Both functions accept an array whose last entry starts exactly at the
record boundary. Their loops advance the USA pointer before each access,
so the final read or write starts at the first byte beyond the record.

Reject the equality case in both paths so every update sequence entry
lies within the record.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Suggested-by: Baolin Liu <liubaolin12138@163.com>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Reword the subject and the first paragraph: the rejected arrays extend
  past the record, while an array that ends at the record boundary is
  still accepted, as pointed out in the Sashiko review and by Hyunchul
  Lee.  No code change.
- Add the Reviewed-by tags of Baolin Liu and Hyunchul Lee.

Changes in v2:
- Apply the equality-case bound to pre_write_mst_fixup() too and add
  write-side coverage, as suggested by Baolin Liu.

The write-side test passes a 1024-byte record with usa_ofs 1020 and
usa_count 3 to pre_write_mst_fixup().  The unpatched kernel reports a
KASAN out-of-bounds access; the patched kernel returns -EINVAL cleanly.

v1: https://lore.kernel.org/all/179634588249.811561.2216961267966619066@skku.edu/
v2: https://lore.kernel.org/all/179653694340.214440.17561939068271018302@skku.edu/
Review reply: https://lore.kernel.org/all/179643157806.1720723.17881170362290712561@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/ntfs/mst.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/mst.c b/fs/ntfs/mst.c
index cc6363413449..64a671ea3bbc 100644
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
@@ -128,7 +128,7 @@ int pre_write_mst_fixup(struct ntfs_record *b, const u32 size)
 	usa_count = le16_to_cpu(b->usa_count) - 1;
 	/* Size and alignment checks. */
 	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
-	    usa_ofs + (usa_count * 2) > size ||
+	    usa_ofs + (usa_count * 2) >= size ||
 	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
 		return -EINVAL;
 	/* Position of usn in update sequence array. */
-- 
2.43.0

