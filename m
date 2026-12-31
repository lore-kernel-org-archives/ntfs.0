Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744894;
	b=w4p3pD5lky1e2Jup7jmMknlTGrSUK1CJ3LQkchOz/ShgOg1pAZ4cgknds3QefmTHZXRH
	 lj4K1fPrh4O+daa0yfWDhC3/Ef8AXgURYDKbFk5AXt0uchoEzyjNYgW3bXAMlohU9a7Yr
	 c2xEJr+xPOC8+Dt8Whb1nUeSD7aYM9WvXPPVpUhPTfofjVxhfH2YLZrU9G6z9AVAUQEBi
	 nB2v4cSGbiY+ww+iSAnPz+k8Owkb8p/KUGFQuNcLVRBT2wScAteCje0sDxRLmd1O1ICzD
	 TWz8y84Q/v2vZLVnQkikMTKLdcadvFJmYel6EWqv/PxWzYBkMtRsiCJi9wfRRMy9rZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kV/QQxXhImWk5IH8OjLiZunTMz+FY7bZVTNrOWJs2tI=;
	b=urJUiXKiuKOa7DDq0a4zpvc5Wp9GfsTi/2HZmR1oi6qXap+zasp4+hhJEfmu/Gxxg17s
	 aLhilWlkIDTrxshscw+OOcAfMwQrpo/62saUnZu/yU96SdBdvDNQtZHyCaKqhWFPervGC
	 t+8yfSyQZ8bDEbUrKYTO5EWEQVbRIroZluvuaEWMxVM9MAQbLb90eA/M6qp9uyJvwNcbz
	 YgxxwXF4Xu180YRDlW64dg0OE2H1xIz235XAlSHi6gQdmXpjv+llhtg8dvwEmnMG8xDVD
	 HoHYcVPlEZZPB17/IJcO0aXVsE9eCw4/z/E67Omp0Vs426G5QjX3VXxzSrdmVvsVzvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TD6ZpeEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F29606A68E
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TD6ZpeEC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744894;
	b=m57Vp9ztSW7ta48PNXS8ujHr7TVNAj1H1AIAMtj/CeRdGJdw8C9d0NLzWW7lBcpTUO6Q
	 9ezZrTFWwepikCtiTkHRZ59M9FRNBhxrAwaGEhdIpz7G28aovASwXNHu5ArqJOGyx2oPj
	 RlsQGvrIOV8YEpFc3cfDqOpWL7UTKuYBjqhSF/b8m5gM6sidXXHbIo8Ym3GZ0J0KWlkjq
	 bRV1HT4K4QN7oNepWAdz9oDHNI0Vdx8xNYRzk56h7X+PwECw8sflxilDdXD9hxKO2iWv6
	 wI/urawiPRE3jBDuAtae1DP06wfsR0I5DE3+dsvG09M9f6pHOYob2BRg9nNcOVzXNMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kV/QQxXhImWk5IH8OjLiZunTMz+FY7bZVTNrOWJs2tI=;
	b=11VO0xkxVJdrddTKpBJ7z7bHyKVdayrCYboMobIxQAG/jxfH/bwWU9EjUe6FisK8dXFO
	 TREXllp2M8xNzf9MvSu3GDBoowaaaISFkTkf1AcRS8A7JECHdwNxoI3wGIe6/jaTLSzLg
	 kyFbW+xw+ESHbfqZ5pBQBu4YyoL26p1ClRVdzaG/g3C9eIDPH7xsRPHap3KUPgFjdhcWH
	 TfzPySn+m9xPZVVpjoLWmXHNTiL0WbRLInDQ7qTYrakoaon4iQJEpIbaMeun34GV1FQpT
	 cTLdb/1ZZY/FeGkOP2ndlHgUIPn7n8lqAwxORZZtOuPtp1Z9XLCYefa3YC6hQOfihDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27B771F000D3;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744894;
	bh=kV/QQxXhImWk5IH8OjLiZunTMz+FY7bZVTNrOWJs2tI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TD6ZpeEClggsBvlBrbSVyQjpDVUoQL25wbgymcftcTya82v5pe5YGbZVRgI4IZf0H
	 P59aRTwymv5PPwGb4h0lCDO2vgObeSivcbu4ORnQy4lUaLNA8JITZgngd+lXkBZD/C
	 Q3C0YDqj5gyX9Ihj2RM9YrBaFAuWAN1bKuWIp5KvrtJvo1r+0HW82+VxuXNSyETKjh
	 /t1Uj1oXZcBIsBWluW6CeCkVCpo4tGmJudM59rjKdV8aqw/c4n/pstF+oCRvCKGW+u
	 9fRN9fCJlNlQt5wy8Bd/Q9ndbnOLhI56DMrxNGO/gkdre4HxTlKosVzG3t+Xfk1aBd
	 ssaqD2y60ROyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC19D54E74;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 20:21:33 +0100
Subject: [PATCH v8 4/9] ntfs: do not end readdir early when the next entry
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
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-4-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3597;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=dEb2WiqTDgg16I2nEFgPiDabKVPgdrV2V2P0nZaC9Jc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1Va/zS6fFOCSNH2qtsDiiMXkDy/q7M/GOrclyPnJs
 L3SeubYUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlcF2dkOHrBwkd5SrDxl86Z
 Z+yXz/n1eYv+Y6XEC1E3GFcYhlnrODL8TzV1LJCvVrokFXZsD6PTk+JDRz7PlTohnhymmWlusfM
 KCwA=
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
index 35dd60b26af..6106ca72721 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -11,6 +11,7 @@
 #include <linux/sched/mm.h>
 #include <linux/string.h>
 
+#include "collate.h"
 #include "dir.h"
 #include "mft.h"
 #include "ntfs.h"
@@ -832,8 +833,21 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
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
@@ -999,11 +1013,31 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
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
index 4edfa02fbfd..a294fb3491b 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -800,6 +800,7 @@ static int ntfs_ie_lookup(const void *key, const u32 key_len,
 	if (!(ie->flags & INDEX_ENTRY_NODE)) {
 		ntfs_debug("Index entry wasn't found.\n");
 		*ie_out = ie;
+		icx->parent_pos[icx->pindex] = item;
 		return -ENOENT;
 	}
 

-- 
2.98.0


