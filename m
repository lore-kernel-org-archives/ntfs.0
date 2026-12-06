Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544228;
	b=2kIFwkcjptqTayk4TS0oxRoIHZN5fuyarmVQ1uQEFmol7Xn4Iu1kma8bHj2Kfd/RZhJk
	 PgvRSpR3i70ZcqBb6i5eqk53ZfpkGdWYRP5H54BKLUwfCOGEnu6UZvTroBZ0RspGB236Y
	 gTeSkbQTU/xo/akFdfmH9AEUWzYxrnTBwbO+w4aMTDGb6dsuD8pwBHLLJQyqsQ8cFjCAk
	 rJk/GIRICPvogptgSG5h+LMWN7twxBGJLia02Z/aHcBIfztflAgeKrbPR+c5xQ2A7ESwD
	 5NMiMHbR2RdHbnfsEYp4xKcPYg6aPGmIvvxF7zl1+wilODtFmYqjheLk5t7AeUEZ70A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544228;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bRHolIxkGv2t/kZQp5c81SP8K4S07B7hKp59YQxcNbs=;
	b=qaaCetrSaSAc02NyupXJFzLEBhfWLp9qRIaOSFJHQ4Q/hQKvorg/3BOsoJfpY7phe1K0
	 /55MWIn2l4ZeoeWKhh1rhcbtEPts+9Dvk9tE+c07v7lYre6nFF2g4YrQpB6mGK10T6e0x
	 xsag0sIo/EsRUAVEoI8FBI0sr+SxJOwn+wezQyX1HQWH+FW68r6WZ6qa04JpEEGMB3dE8
	 Ms6gtShLx0Jr4hKis90IOaY/MfBb2+jMWA5SGCAjPgVrCprF2v/ree6Wqr47CqTHZIEJy
	 xv+RlWhkD/4zGg583zq4YkcqL0aKiyVXroehczbdpbQC5aYoZOeJaGjW9ttrpFxcihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=rD3uGRAl;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TeqMsDd5;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41DB606A31F
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 08:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=rD3uGRAl;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TeqMsDd5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544226;
	bh=PakdvwJzNUlIjXi87q6davJnzZp3Huc4t1X+rqF4/3s=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=rD3uGRAlJaYrkIxJqxOpnpywL6gvJ/+yWCUNWkZvc4hZUg3k01dlzD6EmVqI0Zy0H
	 kFJ8UFySlAGAwMHu0HgCv1Mx1ESjnvItmqxqB8Ghu9mpLHOQJts1IuI57L4fotcF2K
	 6StN9fIlDhpYScoBo3qYeSkTp/lscSjz4/yugF/SPb79Qe2m2F7c4jrWKhnOzDgry4
	 UZEWgJu5whL13fYdqPRO4X9kzbrUpDPp69xcqEZEKhCExKmjX/uvC+fAFI4vUrTmII
	 EmEX7/UwTHAlQ/LcyzbJJtS4c9QQPL3rd4++iLWI1gkTOv/WxiQ0o0dmGF2jPymGHI
	 2YAXxNcLxMTiA==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id j2QwBMEZRUedmSDX4Qumyw
  for <ntfs@lists.linux.dev>;
  Sun, 06 Dec 2026 08:03:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544226; bh=PakdvwJzNUlIjXi87q6davJnzZp3Huc4t1X+rqF4/3s=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TeqMsDd5GV+FDYz1OkZ2Cj0X5PPc23+oUzLap8Mdf4oLexSM7bE4TTiopqHhnUr/o
	 +EmSe+5Sf34if1aCIcPS3TGwvoDsjcBmrQha4nWHsr8rKLqFz9GdIYmI0JpA81xGLU
	 OjYZmPXZIE0D1JwPNKD9mmQpwGDrLk1K5jdO4Vhqu6Dyp1VjRNJcgywz15OMiDkYZY
	 vmulrVXnC1Yj51/jvUzYEFnQrNahQ4OIeMIhWl2EIoPMlgk7d6kdr5h1yNn5C2/Tca
	 JvLtFeBU7om06XsZRq3u/UGNJNLeUNrit/55h8CFzH+1Qc9vxa1S2Y+m9XFflyI5+t
	 XKlnPkftqE9Kw==
X-Session-ID: VLJbrIXfRdSvOUhFumZm5w
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqKwFxMlFqJZ+Hm9Ko2w+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id VLJbrIXfRdSvOUhFumZm5w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:03:45 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: reject update sequence arrays ending at the record boundary
Date: Sun,  6 Dec 2026 17:03:45 +0900
Message-ID: <179653694340.214440.17561939068271018302@skku.edu>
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

post_read_mst_fixup() and pre_write_mst_fixup() decrement usa_count, then
accept an update sequence array whose last element ends exactly at the
record boundary. Their loops advance the USA pointer before each access, so
the final read or write starts at the first byte beyond the record.

Reject the equality case in both paths so every update sequence entry
starts within the record.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Suggested-by: Baolin Liu <liubaolin12138@163.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Apply the equality-case bound to pre_write_mst_fixup() too and add
  write-side coverage, as suggested by Baolin Liu.

The write-side test passes a 1024-byte record with usa_ofs 1020 and
usa_count 3 to pre_write_mst_fixup().  The unpatched kernel reports a
KASAN out-of-bounds access; the patched kernel returns -EINVAL cleanly.

v1: https://lore.kernel.org/all/179634588249.811561.2216961267966619066@skku.edu/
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

