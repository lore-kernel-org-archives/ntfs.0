Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895657;
	b=PjnL8qHOE9mEwb+jae10QlKLgOjULZmCQtAb9GpLN8gWEZpc4bMeDxQI9GVzAWCq11Wb
	 Kz8xGhq7feRzIFIHdNXVa3djSaMUQaC9iMIJDxWFbAjIgRZC9Q4itoCWhZ9gbXjQs6Kvp
	 3t0mQVEQMW7udywOA4jDUwXQw/QEt5HDeXDBEgNSxmBculNg+1RtZwoBr/iO13SIHTTCN
	 XS7/bWWc/lILe1y8biqRs8yTDUl1sj1UzD3AZBCizanQz5Te9LLFMXku1pikYpFxUtb2y
	 63zWOccuqyjYMmhnhWtfWfiz/gBMNHoL06T4QjdHUfsNLmHpfAZrtHibe1S5aRLFw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895657;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P/dob6QR9un4Xo+afrh3WVXeNNyMNZUhkb8n5v5AHkE=;
	b=0VcyXc8jVtzHLpj75qWKSFYa6eWBGwdpu1bKpo8AZXg9YH2zw01ALhEXsVLWrA0cGzbR
	 bEwm7ZYnat/2Om5+6EUuwpSH5Mm5m1DSm518Dp8WtUEh9fK2c69B7IlbLNxLJndOMLg1F
	 0iSRb3w4ZPGej+eHjGdOOgvDuUH//1X7n1SYo/7uyChgVunSWa8/1YxvsQLfBReY/BY8V
	 9gT1bcyIxpMDKF9fH7zc0+Xldz5ltXzLFlS0crgaE7Dg1iNFbOk01xhYIRHI6lPZVZQiL
	 d2g10ghD7fwI/eP/8pd3SDLdejOwqqmDj96Lbiu99g1eMyO1cEvo7NPaJQlpuh5mV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p0wq3344;
	arc=none smtp.remote-ip=95.215.58.214
Received: from out-214.mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D238606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D238606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p0wq3344
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=hLE9a3g89kLZnyLCBn10QuZR0pJb+U97xOZCXTsg2+M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895654; v=1; x=1799500454;
 b=p0wq3344BOaCc+jsHvSZudCLJBcd3rgtlrhvjjssW6BzdCbEYCfxP2ySEoVI3o5VBn2DVzGT
 eAYv5FPjnvk9/x/PQvicpj+F6AagEijVBbdfLKyVOddc5eFeLhCUy+7j73bm1hV1qlhK5akQndK
 sB4pJssJGGPwzFG4aD1IDZdc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 940a604397676d41;
	Sat, 02 Jan 2027 13:14:14 +0000
X-Mizu-Trace-ID: 940a604397676d41
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 2/9] ntfs: allow vmalloc for large runlist backups
Date: Sat,  2 Jan 2027 21:13:43 +0800
Message-ID: <20270102131350.4075350-3-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102131350.4075350-1-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

ntfs_attr_map_cluster() saves a copy of the runlist before merging a new
allocation. On a fragmented volume the copy is larger than
KMALLOC_MAX_SIZE, and kmemdup() warns about the allocation. generic/299
with 512-byte clusters runs into this, with and without large folios.

The copy does not need to be contiguous, so use kvmemdup(). It is
already freed with kvfree().

Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index cdbc51ba49..9f3f6e3519 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5646,8 +5646,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	lcn = rlc->lcn;
 	clu_count = rlc->length;
 	old_rl_count = ni->runlist.count;
-	old_rl = kmemdup(ni->runlist.rl,
-			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
+	old_rl = kvmemdup(ni->runlist.rl,
+			  old_rl_count * sizeof(*old_rl), GFP_NOFS);
 	if (!old_rl) {
 		err = -ENOMEM;
 		if (ntfs_cluster_free_from_rl(vol, rlc)) {
-- 
2.53.0

