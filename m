Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847644;
	b=oAfKoa35/CDEuMjNbwBgQI4T+bbDgYjoGmPrxsJvZSVFfSR8qUvFCKMM0YHg2LePUEFW
	 7Qd3//wsopu/9L+Ja835Ao9tfd+Tgz1xc43n0NU79MEhClbPMiJHydyGN6+M5X+w7K5Lv
	 fMX7ZnpilUt3uptDRXiHf8BlGhzBbTjiMxPwSZelqIJXgrQ1EtvAF8BPHXSk6F7cVvXX3
	 f5H5VU4CyNiPjaWCWmwfOmxjPi9KPKjg80wu3oTKn2eopYY7zJxibP+7nvcLWaDTiX1N3
	 z81YOwGBI3M+dh9SP/f0Mhkue4qVdZ2uD2PuxdjyOWipyhZWvzjczGs4wt1X6ie5a1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847644;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTX+GXPgDhKluWg2rXvauFXRzLZH0Zy23/DxJ+tcZJI=;
	b=m/g73kRQZbHmppVKyk0lyYFhfBnrvDw9zAi/bKxbIqEkPz290+SC57E64DXlj8XscmHu
	 YvYlFeGaur0me87llgJa9VKNsIalqtJnJBe3gqB3TDgTEJRWIi4K8XKIdRhDjUGHnX68v
	 DH3NNlW3SXaGI3bKUFZGGBjXilADIumgl1V5YXNSBVaTIDqKX3eEW2ri4ZpCe9TaOkNnm
	 SGJ2L9zHz4gtECfShdquOlzSsQlm2XvKW/2K1qBOF8jtEW/55UDp+Nw0xTkobjBD2RGIw
	 BjfIekDhAht5nRHHgjjoJLqnu/E9alNTF0ZpEh2V6DfjtOgZTckoY2Re/nrdO4Qtqtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eR7rbTKX;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C7F606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eR7rbTKX
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=TODAuQYZwfVGf01c/hwzLov1+wmKAvrtvVq8ErbncBI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847641; v=1; x=1798452441;
 b=eR7rbTKXEc2Ml15peJ9bzdXugvhqWbyP0/hFnoUVYk88ODakCReUYTxwoLOKzsBG2hiIkHz0
 yeP0ewgx7+UWBSCu1KOW/o3uAkN8OoqApCA2yE8pAFTlH++azcuWQmbNVEket5TbYpV89XfRrMy
 4o9yjvV1EeWJQP9aXZVPmMG4=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id cbe4dc492f443232;
	Mon, 21 Dec 2026 10:07:21 +0000
X-Mizu-Trace-ID: cbe4dc492f443232
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 03/10] ntfs: allow vmalloc for large runlist backups
Date: Mon, 21 Dec 2026 18:06:47 +0800
Message-ID: <20261221100654.1774911-4-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221100654.1774911-1-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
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

ntfs_attr_map_cluster() backs up the runlist before merging an allocation.
With sufficient fragmentation, the backup exceeds KMALLOC_MAX_SIZE and
kmemdup() triggers an allocation warning. generic/299 with 512-byte
clusters reproduces this with both order-0 and large-folio kernels.

Use kvmemdup() because the backup need not be physically contiguous.
Both normal cleanup and rollback already support kvfree().

Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index ced5665ccc..6145d62531 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5598,8 +5598,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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

