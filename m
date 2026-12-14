Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233335;
	b=dhks9FKTUewUYQF6ylb2oiAvIpThRes+v9coNyJDRCx/qUAYXHxE6mBtra5eSwaE6sUy
	 CX0FvFKI/rEZ7aOM0sKn3KSGsyrJ8Nb6aKTK8S7k4atJ1/uMQUdpadFBuwrCOZbR+uJth
	 EuH/lPjrWRTFy442D1V5xWf8aPYTbaCNk8sWM/+nvnH5BT9GQ0QIGF/6tGXqMh7yveh1H
	 q2FocpZUDUXH9GvKeWiAzMZ+1PEmxDsf4zWMckkfDVyMn17WaqktsruHa2tAKvZ1b+3KB
	 ud/iCXmMKJpsq+K7r6v9HlkMDKW65W1L7coTE0XBKrHqbbSqLxkbpoqXQVNKaNjD30Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233335;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WEox2pxjefU/lxY6oQ0CNPsBiyaFeXX/chPalfipXGU=;
	b=4hG7Bj9RbSoXRwvkzP3+x8D4GZk2k2scEB1iHmuYK3AjnoRGPETYSoBDTwMze3JIwlNI
	 4l9p5hMkojc0ZJ/LUGSXFcueti2Du5zhIamsklq/pKrcI14yT65eADTqQv9si9LrO+HGV
	 B2PB6nlC52nibIlaVdvrtnnekXu6DJ6fuWU57IBJjQoSzU80Jvo9lAFuC2/6rq6d18sJv
	 Yeyu9q+TCAkvGdZ8bvxCjRCexgbw39PDoCCCMfuy61QldgHtI/+Cv0cD4BZTvHEGuzOnl
	 D93iiDQOiNdgsrg/cwJFrCMfIPZOtyN0Ra0CCIvas/jIQ5zbfqdHmmW7V5NffHaz3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wD6gt9it;
	arc=none smtp.remote-ip=91.218.175.146
Received: from mta0.migadu.com (out-146.mta0.migadu.com [91.218.175.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9A2606A32D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wD6gt9it
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2ano9wbUYNT7eNxQOQ7FB8KuW9GHBkOeqqGSupKcUq0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233332; v=1; x=1797838132;
 b=wD6gt9it7Eo71i7bM3jyTQR/PrvXclmSLzP2ZYpLFonjK7yqAceBXw5j/wXi0hWtB29PFNMy
 oJ4GTj+XFx2VUI9luKuu1Uxq9GjsdJyJZmbTA0kFGZxC3VWH6kQ5qRyK2gK+M82m1bGctI0ywzQ
 VHQdonh5HmlQcW4GCPIcwFiU=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 135744433d498a26;
	Mon, 14 Dec 2026 07:28:52 +0000
X-Mizu-Trace-ID: 135744433d498a26
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 3/9] ntfs: allow vmalloc for large runlist backups
Date: Mon, 14 Dec 2026 15:28:12 +0800
Message-ID: <20261214072818.1026045-4-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214072818.1026045-1-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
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
index 33ce9b81ff..75b86aa092 100644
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

