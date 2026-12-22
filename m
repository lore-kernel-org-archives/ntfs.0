Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944356;
	b=4S/nfDS9DIpcnk8T72OaaW4TktJBn22NzkoKRDCHdfqZqTbmu7HQcM2iv87W5F+bWox+
	 FkY5q97/IC+IdXh9IOyI3EbX6tY/SdBw1gvjbjNGxtoCnniXRbYE9Q4mcnH6V33RDs8Cc
	 T+vqzbPLhcuT87Rh3JOLBQWPWagjr0eRW1EynNK85cz0gvQxVqcy0yZxth/VMZLmuQ+pv
	 QxKQCTjSb/68FDHD6HhUhs1xOIJYb8wkxB58wTwgGfY4B2IEsTwR+EUcmkykmBmdm76Rp
	 b0zo4ZBI9KmbB5rXSBBM8IaJ9Ydsid/dk1E3K/cUUEvpxff8YItu00BUvynUiu37Vrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vzd6Ks6PVrGoEoaUZLi8LSNqE559SUvlzqHm04tO98g=;
	b=pNkSp4rHzz4f0wVZY3biC158cRUj1fmTbVgNvHlN047MpicJXS4x5PFzf7YIkrKzTPgO
	 xElggFhH66T0Qd6Iq298AEdveL5l37vTpMBNNOJ7xsAGzWc9gChGq9OJZiyy142Woy+Km
	 WR5BzFjYXg39U4d82BrVHRjroHj1CFDOKesN++5nO30kQnaI3yH4jJ0BsI2AuX41bSq/S
	 BdhmTUrHHXpBaFmXnZOelqVAquiS7X3772WvISgYWdWY5wz5sSr2iD/Ow5+sTKM3ME5GK
	 +zsBAh9ZdLRtfO8PIOazj0Ael/j073Ysn/osl1CdHPwNbS350B87mVeYXujwpxoFnng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N56uMc/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8CC606A334
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N56uMc/J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944356;
	b=eh/DDyZjfLLNZHpJssxbXUlLEDLheeBLJmXGjaQmFvZjY4/+y/s0D/6vT3z57Qbbw8IJ
	 RxqJoUXjsjQGF0tvalyMIJ7V8ipRlK/oVeEWjRrqaxdidumHB2UPcRatQfZBZzmAac2em
	 cL3i9Y/ICkPnXkqDAiDNSLPONvfuGIsOSL/Y+ZBdhqnNX/gTqc85YK7Cb6hgn5tgeF5IQ
	 EieFB2yc1xiijwKztTsgWsEAHJDmPl1zFT2uznXnUQDesWaqUNHoxpAF3yMY/x7YTwHNw
	 1ERyxGF4VrhuoRzLnlmM7doO6zqFy6LmVPQWq2xn0d5mUP0JURK3GA6bkX0A43sFKhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vzd6Ks6PVrGoEoaUZLi8LSNqE559SUvlzqHm04tO98g=;
	b=uNpCzlZ5bZ7vfd/s5vRk1QI5dvQ8cO4FVzTgX0kI9Ki5w2BYkUGzg4vL3k7zOY4h7RIi
	 MP3O5zgNdGrlW+/fkoMI7U4HddaAa/CxIvLOsgQ0pSL9Ye5wpS7nWVnHqjVErhRNFpdYR
	 TYSvCxj/AN4saUO4BftwKQA1kcLmVxjVaIPst/ViXYUCcymSrnaeHycN40uwlpLwJvky+
	 NAT2GQ+07XBOabs3uW9B0TO2tNZQt2Lfsr1S/ycqD491LXq6nQykgDysR6HJmBF8TTGKQ
	 tgJdXdbMDtjrN9l5AwrG0TxgyjTLeUsZIgBVKv55n9yaX2zu7kf1gt2XjizfgiGsLlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A0F51F000E4;
	Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944356;
	bh=vzd6Ks6PVrGoEoaUZLi8LSNqE559SUvlzqHm04tO98g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N56uMc/JcnBzJMYioBCm7awOxI3D8hyMK2uCVWdPmgAzewIUZgSD0AInfxwbqlSqO
	 7+YHW15HJi3j1Y97Kk7++moYFBI0uMyVjq5ICFszggkjvhAvTUp79gIhy7x3FQztog
	 3/G0YCb6dwguRD0vl9LoLLZTug9TnvX3CfzaXNrqtY8srxSmRp/qQpHja7+0kJRptS
	 h2R0vUhLJ52o3ZhXbQU15HXGsK5r5TlhTi8Hn3dtXk3npVrj21+UP3KvVx9YCcTZk/
	 HSsbuUNDWUDodLJ6Do93M1kYJq0EPUqF7/K/K1+2IrHtFWgm0QbU0xN2IEVd0mSJuk
	 jYQQUKERqNBMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8D45567C6;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:15 +0100
Subject: [PATCH v6 4/9] ntfs: do not end readdir early when the next entry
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-4-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3598;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=AQT9KBV9cNSY7Zp+RAQom08LpLU36Rt19GyExO5dOtE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEsWN1hNCJZ4szpA7FXj19u61sas7vJ6WsrzktVlw9
 kxodr9ARykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZSk8XIsGtph2ObrBVTHuvu
 1PemEjxZz0UuSXovOi+ZmzM3hN34HMN/Z9+GX1/Erq/8+dtm0e8Hq1V/Tt3Cw7JQKc3KYUbAyZa
 ZHAA=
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


