Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370601;
	b=Q1oT4swA9+Ix+tcKt4E4jGFDSTNf7Y4cVO0ygzijdfiOvoTzkTYPzqT1wklR/A0C+p5l
	 /CThn3yR9PmCiwAHvwb+Po0M1lJQIb8G/9Ouraqwx5+UDD1gMBlr+Zayiwd6D+Zp6TSn9
	 7ka4iXjjiAmLS1rC4uigkvjUbC878KDjC9n67w5DBOinHiSZjpLH6FIIRTNjXTy5JHDFw
	 zU71FHGIMoxpzBX+ZDd5/MWOKvF4FrtusLwk3wtwXkMqHz41csNx5QQjuCqkgOvI1I4T6
	 MrOxUrstxssVNADHEeywdq5P1/ZxOTU/AO5PZZS99eYhybqIlOmLsNSJPID/0ljd8vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370601;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=wU8Kr/IqOrJCyFrB54ThMmS8b57OcP7B1Sy+FlNc1Pg=;
	b=q7yVw1JmRAg4o6Z5bzl/kSjoJ53FQbVKCx4rcVjqVRiVoGrLyRZpvy7TZHJOzRxUn+2x
	 QngKKPup+he3rXvrKqdTUxlHmoVbcD4I+suYMiQVVn+RWhrMZJSqZjzikcxWqNxvWvsNR
	 rjsWR4jEKWF1asiwv6kD95w2NkEjByi3rTVOODCfe0F3iUMY/Ksxvpp8UEDpJhmLfWikz
	 EeKh/YPgVkXs+ueSDIwK1Kr+GShDLb5z6VoYMe2KGjkCYU2fiXTUpscG45QRMmcodltx7
	 sdpdW36VBNvN2TzJXZWIZYeWLsLSUwGvxDJlCJT88JrPrqr72P+VcyhK8jIeu+lP2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mcbtu4Ht;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A668A606A32D
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 07:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A668A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mcbtu4Ht
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=wU
	8Kr/IqOrJCyFrB54ThMmS8b57OcP7B1Sy+FlNc1Pg=; b=mcbtu4Htxoo1GBOrYA
	jJcbUfexnKmXY6hx2E/GKdvgWj0NEcoygZuS75uyKcE7W6qhjl6mruo7+vZxH3bC
	Er0IfxbFTLHIsMX7T4Jd8XWAIVVyDmgTWEGA+WNxwnqNF/oppmC2Vpdo0V/+rn+/
	qnR26WBWCRZqBZk5x+aQyFSe4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4GUcBJrYj1wJw--.8797S5;
	Fri, 04 Dec 2026 15:49:43 +0800 (CST)
From: Xuewen Wang <wangxuewen_ky@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Xuewen Wang <wangxuewen@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 03/31] ntfs: retain directory iteration state after errors
Date: Fri,  4 Dec 2026 15:48:56 +0800
Message-Id: <20261204074924.3927421-4-wangxuewen_ky@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204074924.3927421-1-wangxuewen_ky@163.com>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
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
X-CM-TRANSID:PygvCgDHQ4GUcBJrYj1wJw--.8797S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF4UCryxZryxGryxuF4fAFb_yoW8uFWkpr
	ZxW3s5Kw48tr17JanakFs0vF1fuwn3KF4UAF1UKw1fKw1ftw1YgFyrKw1Y93W8tFWkJr13
	Xa1ktF45G3Z8Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRtPEDUUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbCzRegiWsScJfX+gAA3A

From: Xuewen Wang <wangxuewen@kylinos.cn>

ntfs_readdir() marks the directory exhausted after an error and returns
success. A retry can consequently miss entries. A saved resume key that
was deleted is also treated as a lookup failure.

Return traversal errors without setting the end-of-iteration flag. Resume
from the insertion position when the saved key is gone. Advance the saved
offset after consuming an entry and keep an unconsumed key for retries.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
---
Changes in v7:
Rebase onto ntfs-next 660cb7022966; retain the v6 logical change.

 fs/ntfs/dir.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 2ff90852bccc..ab53b03ba361 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -822,7 +822,9 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		err = ntfs_index_lookup(private->key,
 					le16_to_cpu(private->key_length),
 					ictx);
-		if (!err) {
+		if (!err || err == -ENOENT) {
+			/* A deleted resume key leaves the next entry in the context. */
+			err = 0;
 			next = ictx->entry;
 			/*
 			 * Update ie_pos with private->curr_pos
@@ -836,6 +838,8 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 					goto out;
 			}
 
+			if (next->flags & INDEX_ENTRY_END)
+				goto next_entry;
 			goto nextdir;
 		} else {
 			goto out;
@@ -918,6 +922,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		goto nextdir;
 
 	while (1) {
+next_entry:
 		next = ntfs_index_next(next, ictx);
 		if (IS_ERR(next)) {
 			err = PTR_ERR(next);
@@ -1006,7 +1011,11 @@ filldir:
 			private->key_length = next->key_length;
 			break;
 		}
+		/* The saved key is consumed; retry from the next offset. */
+		kfree(private->key);
+		private->key = NULL;
 		ie_pos += le16_to_cpu(next->length);
+		actor->pos = ie_pos;
 	}
 
 	if (!err)
@@ -1032,9 +1041,8 @@ out:
 	if (err) {
 		if (private) {
 			private->curr_pos = actor->pos;
-			private->end_in_iterate = true;
+			private->end_in_iterate = false;
 		}
-		err = 0;
 	}
 	ntfs_index_ctx_put(ictx);
 	kfree(name);
-- 
2.51.0

