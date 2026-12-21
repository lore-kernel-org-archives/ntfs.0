Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847651;
	b=vrCUy+ABJJhUfRwWFHve83AzPxjbW7/Pf7ZzvnQXwIGcOV+nX00MIOOFcXT6EB3w2Oo6
	 H9+hVE+QrKpP7wt5sVEyPo7Fx7cxT8e+gygaOc5bSi3el+/EcbIKx9hBu2ohJ6AmPOk55
	 ukczoFoYfrw48gN6m5rLCdnDMpDaUaxj800l+PzJhgKh4e2wewItCZFevRbz3DbzQO6JC
	 g5WiPLHFix5YmeLsbJ1wzXK5i9JSrNQctC8nfs50sqdhtHHqJ7IW0kvj1LNEEXJS+L2WD
	 wPm4j5AkIc3f1It3bWkQKOvR256A6KeBVipBdGZ89W1hcqgLYDEXFtmbaRYvmW77jtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847651;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RCgG1qbYKzAVDY0Vv3rOvQNImDEKXOHBprHQhgY1q7M=;
	b=OFLzCIJODjk8pbhxEMxWeq5F8eXs+dk8w7qwup0jRJoYyJ2cA2HpDhpzB4DQhbjtSury
	 f3EVcCyxegnjZf/OeRyHrCgDmdo1yJLmK2JDJZrjAPixkek1RWILzleF31cqJK/jChOHz
	 4AmjR+I/j4BbRoOqxlB+8ZrKQHMP8HmixLVT7RNM8zctVQU1SYqQgBWlRssmAvxfYT47F
	 fOEn42YurHOPWNaRQprhP8VOdraFkK4T38H9r2pLQ3zZCx3jB+1yaZzhPUmBQP43IqM+l
	 sOiAwW/WTLhM4lRYa/Xdn/VweiNpFfZ5i/is6ppzG5IvkUxLPFe8JprWXJm2SJDzZyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OAPsvvwh;
	arc=none smtp.remote-ip=95.215.58.110
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C230606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C230606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OAPsvvwh
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=qyvw7ohQLTOKq5fYqC5bnhTb3RwgwZysRSBq20vPsOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847648; v=1; x=1798452448;
 b=OAPsvvwhbQYurVKs/d+JjmtSHepO6oTR9deSu4gnZkOHtAC5f96rIciBYWqO+EeIa+jDVc5a
 slR8fe3yZnddDCUk39Y1YvRXo4f75488Fs84QlQW/0LsGUtt7uQTX4FNmzAmIxKVM290eD/GXJI
 dQAH+AQdLzF9FaWXQ6KAL5BU=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 5ff86d021bb79c70;
	Mon, 21 Dec 2026 10:07:27 +0000
X-Mizu-Trace-ID: 5ff86d021bb79c70
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 04/10] ntfs: reset the bitmap search origin when abandoning an allocation hint
Date: Mon, 21 Dec 2026 18:06:48 +0800
Message-ID: <20261221100654.1774911-5-baolin.liu@linux.dev>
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

When an allocation hint is exhausted, restart the bitmap scan from the
zone cursor with a matching bmp_initial_pos. Leaving the old hint there
can prevent the zone cursor from advancing after the restarted search
wraps, causing later allocations to rescan exhausted regions.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Link: https://sashiko.dev/#/bug/linux-307af4d3-d8a7-4fea-98ec-7e5382fd3e91
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/lcnalloc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42..fb2dc76577 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -547,6 +547,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 			    zone_start == vol->mft_zone_end)
 				pass = 2;
 			bmp_pos = zone_start;
+			bmp_initial_pos = zone_start;
 		} else {
 next_bmp_pos:
 			bmp_pos += buf_size;
-- 
2.53.0

