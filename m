Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957442;
	b=XIx08a974ZrhZXwnmdJYsENGfZq1+NXv3X9elILDuZhMTKRNXLS2j257kO2PF35pVdM8
	 Krg5srZead21sAwhjc82P8ddWltKoW/hbwPkuBC5emfoxZDEMd02hA5vRA+78nMoiqrQ1
	 c9dJVws+WZSNpRUQLzwnu88NyUGd7CH5qkbtvq2SE2vzm+Ici8uOyTKyaqGjgN0Gmqs/6
	 N5R/3sssmtnIfplIeRTPDVwXRLC5eGJdUF6D8C73EmBTPuRWVng3IcjgJkWAnNNuIMfhV
	 Xrf8o03CC3PkwtANBykj9zL8ZcrdsnjsxxZ1MJG12XsvJDajxTmQjr6m2xiaaLbSPZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957442;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vzd6Ks6PVrGoEoaUZLi8LSNqE559SUvlzqHm04tO98g=;
	b=pXs/3fGP03bPsEHGv0X1WVwFv3nE9m8fYhal0cHeKgo8rhrgkzH2a4/oiClTIWYnnOVc
	 Zag+K1kxRIQmk9g9dLj6sCkpfVV6kV6BVEiGbu7eDjEV8J8v2/AFC6/RD7oDwakgV12pM
	 7G30yAbWtnx6AQjnNpvl+y9/KvCTrzzLT0EmkCP32P+F3Kak/7fyAqXzj3oekRlwGkMRr
	 39y19OZJdaWvhc91YVjDNpJNrlPGdbi51c7GNsbmss+oveVP5beNNMErunXup8HKfbqEZ
	 /fcsrND+kmI3FJ5K7Rt++x2cL0lr4ozcoOYWlqwtbG5FXtdxTew/Lz0i4sJJnsxsSZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfDRKhy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269D4606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfDRKhy6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957442;
	b=GLWCa4CKDpxjvGPr3+Nxusi++pzs9DoKivotJ1AUOxtU1oTB/RxT1DbrRlgC+k38vFUc
	 fYTEaYuU6JJBd8lp56X4Xwu9LjlnFaD4hBO/pEKu8YglNRbnv7WvM1CK30lJND66TVy7i
	 q1PwmP8G8Rz9qnYsgAuOtaRV75slVkQ4iEM2/5nBX2UB4zJL0ur8W+ScmvMgIkXJhhBYl
	 SeKlYelFw3f0ZZuETVmIuaCEXcpaF785/IEd8JkdMSUJqmdmGrw+DXF3T6uJrmTYAWEFR
	 2uZQACJAbgg6q7vULGaYMdRLnxHY6Bp2BbDo+u5U0D9PxUP32nZE38VPyWssB6+TEDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957442;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vzd6Ks6PVrGoEoaUZLi8LSNqE559SUvlzqHm04tO98g=;
	b=KWzY4MIdO42VE1lBWSqgIsUlfO5qujBWPjIfQTVvMTxxrlPirHxSAGv6Ny56AEZeYRo1
	 2W7GP/03h6Otop5dHzvxZKeUSvGAta8OWJAbvvXyDrVAu8a6a1zaZuTe5RM4sUstGI5PZ
	 LPuW0wyUT2NwEOU2fO4fqCEGRkGdkRiRV/kyI7YQBrGv5KjnOJO+NpPvcX7ZFDZaG51qW
	 5L1zoZo2nO1+WnAnTW8Bjreh2ImBEI33QzBO73Ker3vAHKluj/5SNZzcTr0qW69IkQm/L
	 4L1sRtK7ur6dbILJs0L4pWTS7gjpByRVjfbLVGiSKde0IyOjVoC39V+P+04eLpgMJEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A7191F000DD;
	Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957441;
	bh=vzd6Ks6PVrGoEoaUZLi8LSNqE559SUvlzqHm04tO98g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MfDRKhy6/mzNi9jel2k9/fGZRyBiPQ5jsV3Gn6pxJctVysQ3+vu2gjNEmWXW5eNTd
	 2gFO2hhVHvt6+wDvRkMY+xbd21+YwiZh2reyPW2pQCN7XCire0/amEb14MMR7UQCh+
	 UMFUpBg8ub+HlRyesucDY/Lo2TUtxdCA+1NIAMvmPTTmiJyO/uLtQlvaPX8RUPvv55
	 LvC/dCwxAzl3tM7iSFOoon2hf0KQGbrzRmL9XblP7ibuYzpmqnWvWPk6mLvmS4WykG
	 nH6Rtpf/1OZIh4UeheBauXmfQwBdM7LU9fmFgEY1qmYnAuG1YmLUn2RJ8Fz2E1LQlg
	 jLnwO33NbEmTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D79DB568ED;
	Tue, 22 Dec 2026 16:37:20 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:20 +0100
Subject: [PATCH v7 4/9] ntfs: do not end readdir early when the next entry
 was deleted
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-4-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3598;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=AQT9KBV9cNSY7Zp+RAQom08LpLU36Rt19GyExO5dOtE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5XbGCyuX9k5PzdlYoz+zdu3Dzu9CwmvlS2W6v+yuK
 C7rD9rdUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImcEmdkWCins0rxzYr3p0wq
 XM9lFuSulLfZtzi+LflTi6Y12y/3uQz/y08dLBH3ZgzdkGk+oX7uh6s35wkHth9Zw6Pf2FFXGf2
 BHQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When the user buffer is full, ntfs_readdir() saves the key of the next
entry for the next call. If that entry is deleted in between, the lookup
returns -ENOENT, which ntfs_readdir() takes for the end
of the directory. In a test with 3002 names, getdents64() returned only
17 of them.

On -ENOENT, ntfs_index_lookup() leaves the context at the entry after
the missing key, or at the end of an index block. Continue from there.
ntfs_index_next() needs the position of that entry in parent_pos,
so record it in ntfs_ie_lookup().

In a damaged index, that entry can be one that was already returned, and
the listing would never end. So log an error and end it when the key
to save does not sort after the key that the call started from.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c   | 38 ++++++++++++++++++++++++++++++++++++--
 fs/ntfs/index.c |  1 +
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 50e0c670039..c0853ae2136 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -11,6 +11,7 @@
 #include <linux/sched/mm.h>
 #include <linux/string.h>
 
+#include "collate.h"
 #include "dir.h"
 #include "mft.h"
 #include "ntfs.h"
@@ -833,8 +834,21 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		err = ntfs_index_lookup(private->key,
 					le16_to_cpu(private->key_length),
 					ictx);
-		if (!err) {
+		if (!err || err == -ENOENT) {
 			next = ictx->entry;
+			/*
+			 * If the entry was deleted after the previous call,
+			 * this is the one that followed it, or the end of
+			 * an index block.
+			 */
+			if (next->flags & INDEX_ENTRY_END) {
+				next = ntfs_index_next(next, ictx);
+				if (IS_ERR_OR_NULL(next)) {
+					err = next ? PTR_ERR(next) : -ENOENT;
+					goto out;
+				}
+			}
+			err = 0;
 			/*
 			 * Update ie_pos with private->curr_pos
 			 * to make next d_off of dirent correct.
@@ -1000,11 +1014,31 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		/* Submit the name to the filldir callback. */
 		err = ntfs_filldir(vol, ndir, NULL, next, name, actor);
 		if (err) {
+			private = file->private_data;
+			/*
+			 * In a damaged index this key may not sort after the
+			 * one that this call started from. Looking it up would
+			 * then return the same names again, forever.
+			 */
+			if (private->key) {
+				int rc = ntfs_collate(vol, COLLATION_FILE_NAME,
+						      private->key,
+						      le16_to_cpu(private->key_length),
+						      &next->key,
+						      le16_to_cpu(next->key_length));
+
+				if (rc > 0 || (!rc && ie_pos > private->curr_pos)) {
+					ntfs_error(sb,
+						   "Index of directory inode %llu is not sorted.",
+						   ndir->mft_no);
+					err = 0;
+					break;
+				}
+			}
 			/*
 			 * Store index key value to file private_data to start
 			 * from current index offset on next round.
 			 */
-			private = file->private_data;
 			kfree(private->key);
 			private->key = kmemdup(&next->key.file_name,
 					le16_to_cpu(next->key_length),
diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42ed0d..b951d8db6d6 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -788,6 +788,7 @@ static int ntfs_ie_lookup(const void *key, const u32 key_len,
 	if (!(ie->flags & INDEX_ENTRY_NODE)) {
 		ntfs_debug("Index entry wasn't found.\n");
 		*ie_out = ie;
+		icx->parent_pos[icx->pindex] = item;
 		return -ENOENT;
 	}
 

-- 
2.56.1


