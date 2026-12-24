Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130454;
	b=neYWAJl+B6FptKpCoHZWGlugFVu3X0HLqhc0KcvUUkSWhNpakyfqIDGwOwrnlP0fMV86
	 TkGqIozesj4VU5ZBPfhJhRk727bstgKbv6CvbRT0OhfXgrJNFsJHy52YiVdDpLdgeW927
	 dw+BofsS5i2juCDIeTRerhpwb+ELn5qRf+T3UvfCVILDDWX70VVRXeQcs1JlNVNvxEubf
	 vxT0d9+z/K+MzIOqaBGVdj/HzSXvymhr+i9+AiSsRkKkScM3/b0ADCH5op8IT+3cgG4Zx
	 qWCSq+dtwjKT6vJRWqfrbL5hYNwOg/pcoT4sIPeKlmB4bvE2ppTLRZKI2oruJxwZFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130454;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2bgmxPEbLsj5RUb5b+93OAaIKcWxOKsgk3yxvduxsgo=;
	b=ofsO2zVKhgtojtsh9FxeZEne64z6kH+wltRlHYISB4PKk1WoVHOJei0Zvk0EOwRkaCzY
	 foqqCrExlmtI3qT5a09Nyx4nt5+Lsi6x/S/y44dcGNsXUwntqePMBbH6aKtbyo26SfGzD
	 8OR99BAqvPnC/d3pqEg7s3bfSTSg3DVI5uoAtHkbkyOWp2+EJUgis0YV2zstBXxjHzNbI
	 FqICXTQ0SXVxVMQnivATrBGEmLUxUdC+czgiTs7Id+yqixcZXCPjFkzaN1hx64HGos7cZ
	 D2SaNGQg2OxOOQezvAOLWPzJWpisQnqUF85APO0ocTa/xQc+zSfvUcrlBxn3Bo7ArbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OOO7KBG4;
	arc=none smtp.remote-ip=91.218.175.15
Received: from out-15.mta0.migadu.com (out-15.mta0.migadu.com [91.218.175.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E639606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E639606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OOO7KBG4
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=JfOLgP8hAjM5y0gBhew8tCTayu3qLlxGgHK2zqDkZUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130451; v=1; x=1798735251;
 b=OOO7KBG4UHha3ANQQ5XYgm4dYRGMKnS5fL/XpexYR9PQQrkccXteTOPBHRM7YrWMRGfJjsyo
 NDnNSLQItzDBr0Fy/HNs/i9to743PahvWOj6jy78G6mIDoTPHqFVRiRxth+AMOtbKm3s1ye+NKs
 lOGWo1cKxJldxkOUGJPLogz8=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 03ee66e3e5a0109e;
	Thu, 24 Dec 2026 16:40:36 +0000
X-Mizu-Trace-ID: 03ee66e3e5a0109e
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 04/10] ntfs: reset the bitmap search origin when abandoning an allocation hint
Date: Fri, 25 Dec 2026 00:39:50 +0800
Message-ID: <20261224163956.715504-5-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224163956.715504-1-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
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

