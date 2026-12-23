Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010087;
	b=cCBxw7lbWpqoihhpsTBd5/wcwmLyzrk/tUrwfJ+k0DWpL0QyyrpAhzer/tEXygvo+2QI
	 7CFgImkBe21eqngMuaudOnT6xJUORy9pf3g0zC4KvoW3JCOAKesug+RjrKEY6Kfgs0dXH
	 6VNQiH1IvPai5HmgGVIZuD3i2RbD20AHGI8098H4nMaaFmD0poQC0BW4HJ6X0b+Kc3t9R
	 zV0vF9MulOnsNyXwa/hpmx1LKBxvlcqkNGAuyUgrvrQwrbIrZi7jkag89Wn5fkoQg+jyl
	 Ba2YIf83J0quZrNPCZRsE/tk/7LJ+0luRYNMGhZBfQiZCX4oZOX7LLBm/4tTIQPGSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010087;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2bgmxPEbLsj5RUb5b+93OAaIKcWxOKsgk3yxvduxsgo=;
	b=OA568mEwUTbjWwJj5/9jK0kdv4XwcBTvZtntFCAfOU0mvg1li+PrX3AoHZADsNSSoYj6
	 svgbSX1xjnG8QEd2iDrG9KgwzD1jf4S6BCscrcPEMAxW7jCCKW2buZ04tbm21vMkCg82I
	 Pu6LSx6uVST6osqqgnc5nRSVyQ/nFHu2dlxGQVqbrPB3ZJnqj1z0ro34GU956nHk8SLIH
	 JyxVJ4/j0vmaMUlFRljdTssnMHyeXjcl2Ctq3v/kQ/n6Q0vnCBX5A/ZaeDjqOTEQgJkt+
	 UTCd0Jtj6EEBMVDWJ0nO1fkQk/CejNWu7YVIwLVH24zsC3TgywRPz8JSinEdvNC7/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rJROUlzC;
	arc=none smtp.remote-ip=91.218.175.157
Received: from mta0.migadu.com (out-157.mta0.migadu.com [91.218.175.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83279606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83279606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rJROUlzC
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=JfOLgP8hAjM5y0gBhew8tCTayu3qLlxGgHK2zqDkZUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010084; v=1; x=1798614884;
 b=rJROUlzC+Vqg9hIRgBNmDJNqpyNm5veTslYcQeMp+Wp1zjg4m7ZBOIIpiS8Z+oiydb8XuFV3
 IG4VnlwiPnyjGKcv8wKmD/3LNzOFLjYRvK5kmbi0fk0kY9uwyZjmx01FoOVOvL1SQhZszoTfqFQ
 Mz7r5AlJhirB1XasF7mc34w4=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id cd5be450b7c7e698;
	Wed, 23 Dec 2026 07:14:44 +0000
X-Mizu-Trace-ID: cd5be450b7c7e698
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 04/10] ntfs: reset the bitmap search origin when abandoning an allocation hint
Date: Wed, 23 Dec 2026 15:14:18 +0800
Message-ID: <20261223071424.2567274-5-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223071424.2567274-1-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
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

