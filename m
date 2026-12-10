Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890100;
	b=zNX8ejqjV95BntJvQq3AfJOZ4nC7N2mrU11rTuaXnr4QTrkHavhydHixYXFZj5kYse2B
	 Yjxvw5ZUJEXQ1u8CR7yvNAi3qo938DmaFLo7qwKWMKdkW8oRAHJSHuRtaPeciwMFE/uZb
	 0tSsmuywfoVj1/dv/kb+F5X3+BNy1oUjDaqCvxAssHjlaWfjzB9FiQfeXMo1/wPChFVYV
	 k9dIhVTsooz+kVSnaUJMLuwbom5c+CqV6V6WYFSHg3V4HXcwBbsxWgwBHu/op/BCqdLqg
	 IEgWPQmiXQo3x9vGyJyydRniJ/ORF1rvPq5FUjOIstgPIjfQGZqo7sUzxZrOmZPmlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890100;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2bnpW2czC4CgEfRl0vYsRSrKQXsQtyEjdb9MX20C3Mw=;
	b=rNMWl5wQJkZr5hk1QgJt3DzLf1CXkeNOBLG+thoBpR8PSfD3WQeI6WmdAKoKDaODPAFy
	 00k3Q5fzSn0pvaGzHMHmbNKt8TZzgE5tqK4OPtWQM4tWxJ8IOuJI1XS3fbvOzYBJk38kA
	 etMhCvAOmNGRUDJjwiBrtX032FMgPgqgupduXXapt5RHUlaPHhXJ5j0BltOXwJYGdDgLx
	 WIUnK0UfTM01f7yJJPDY2dYudjnLj7MjsiHyLSLiVBDplHEnc2DM2VUFP7gWIUBv7dhbe
	 7vPD2dH96bzRET3Q37y3lE4kXqvu0vDrVrO+W9xMZCEoKQ5puID44r7nnixS444RWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="Zlc/gmFO";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=m5hIAbj4;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588F3606A325
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 08:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Zlc/gmFO;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=m5hIAbj4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796890097;
	bh=TvAd+eWoS8gKKsXYlYCe8KVLwpcsTuj80VvQfcmab/c=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Zlc/gmFOatZkLjh/aqf0VpJiqjT4Y4XjKkKbb0sCLMMBIZU+vGBzrjgWxXNoaT3EI
	 bhfl90MT3aGflBfK2ySv1BT8mYhnS6qlAlzmcDXDhAwHO/PaFd6LIr34eK+nn9bl/g
	 /a4qk1yuVOziAPJ6tOeTk/IPeHiwpALzh4E1nhEFWjSZQPwOtXYslqsgC0CitcmkBx
	 GDx8MkNb2uXaURKBYaPrgiEQJdDG7/XjC09u/W+GpRG/ldkpXY9EVQSvTKrr3b/7bz
	 GUTH92KCZgYDe7YgI8VHS23kR36mTooLEqnKJgrURI6wC3PU8ZXC1Z63e0RWfgbIz4
	 EMgNtjIaYGflw==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id rO1sxl78ReSY4OHsnEeByg
  for <ntfs@lists.linux.dev>;
  Thu, 10 Dec 2026 08:08:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796890097; bh=TvAd+eWoS8gKKsXYlYCe8KVLwpcsTuj80VvQfcmab/c=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=m5hIAbj4cekLhhgeaH00hIzJXlnp5vbjpvm6/5kxcS8Z3FuVF0c+ZcUrZeTphwi7z
	 /o03huFGdeib0COllqNvvCdJzJGpDLYx88/ea3HB+o9a2hR319ideX87RIakL3/qhj
	 DYsQPf/ptGNPTU6eSuDNIXsOiKrKe+Of3BzZIL/WmznGg99eDTsgbDt9mx468TtEBs
	 7C7YBBOJzYlpz8PSO5hQTY5cYf56b24hleBpGWMGP0k4gw+4tyAPtGcd5rC6X1IYHb
	 0yTf7CwyUhA4athBTxREjBwDDIV+tXaSLjRPJuWJq8kYVonXe/Ofl+GNq5othepiYb
	 E2s2fzlq3v+kA==
X-Session-ID: vV7A-Uw7TlyOIIE7nFDeTg
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: urb9aAMlFqJZ+HmXaxMX+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id vV7A-Uw7TlyOIIE7nFDeTg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 10 Dec 2026 08:08:17 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: reject update sequence arrays that overlap the record header
Date: Thu, 10 Dec 2026 17:08:16 +0900
Message-ID: <179687267731.2210415.18327390470602548929@skku.edu>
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

post_read_mst_fixup() and pre_write_mst_fixup() check that usa_ofs is
aligned and that the update sequence array ends within the record, but
not that the array starts after the common record header. A record
whose usa_ofs points into struct ntfs_record is accepted, and the
update sequence number and the saved sector words are then read from or
written to its magic, usa_ofs and usa_count fields.

On the write side, pre_write_mst_fixup() validates usa_ofs and
usa_count and then overwrites them with the new update sequence number
and the saved sector words. ntfs_ib_write() then calls
post_write_mst_fixup(), which reads both fields again without any
checks. With usa_ofs set to 2, for example, usa_ofs and usa_count are
replaced with the last words of the first two sectors, and the restore
loop in post_write_mst_fixup() can write far past the end of the index
block.

Reject a usa_ofs that lies inside struct ntfs_record in both functions,
so that the array can never overlap the header. Records written by NTFS
place the array after their type-specific header, so valid records are
unaffected.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Suggested-by: Baolin Liu <liubaolin12138@163.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This follows Baolin Liu's review of v3 of "ntfs: reject update sequence
arrays that extend past the record" and applies on top of it in
ntfs-next.

Review: https://lore.kernel.org/all/c9e75031-5779-463d-9c76-41f5d6473add@163.com/
v3: https://lore.kernel.org/all/179679050829.1673912.5214935279609549711@skku.edu/

Tested with KASAN using a test module that passes 1024-byte records
with usa_ofs 0, 2, 4 and 6 to the fixup functions. Without this patch,
pre_write_mst_fixup() accepts them and the following
post_write_mst_fixup() accesses memory past the record (a KASAN
slab-out-of-bounds report, then a page fault). With it,
pre_write_mst_fixup() returns -EINVAL and post_read_mst_fixup() leaves
the records unchanged, while a valid record still round-trips through
both paths. A clean NTFS image still mounts read-write, and files
created on it read back intact after a remount.

 fs/ntfs/mst.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/mst.c b/fs/ntfs/mst.c
index 64a671ea3bbc..dfcae1fb2b96 100644
--- a/fs/ntfs/mst.c
+++ b/fs/ntfs/mst.c
@@ -37,6 +37,7 @@ int post_read_mst_fixup(struct ntfs_record *b, const u32 size)
 	usa_count = le16_to_cpu(b->usa_count) - 1;
 	/* Size and alignment checks. */
 	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
+	    usa_ofs < sizeof(struct ntfs_record) ||
 	    usa_ofs + (usa_count * 2) >= size ||
 	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
 		return 0;
@@ -128,6 +129,7 @@ int pre_write_mst_fixup(struct ntfs_record *b, const u32 size)
 	usa_count = le16_to_cpu(b->usa_count) - 1;
 	/* Size and alignment checks. */
 	if (size & (NTFS_BLOCK_SIZE - 1) || usa_ofs & 1	||
+	    usa_ofs < sizeof(struct ntfs_record) ||
 	    usa_ofs + (usa_count * 2) >= size ||
 	    (size >> NTFS_BLOCK_SIZE_BITS) != usa_count)
 		return -EINVAL;
-- 
2.43.0

