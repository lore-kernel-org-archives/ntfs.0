Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008042;
	b=CWgDnuxWMsUa05fEepM9uBkINMFJ2R4C9UkXh/PKsvkg2epB/tLu19gYxzqtsED1rqqw
	 D31f4kakHh5FHAW5FwYXuOG2j6nClXVBnbNZLuYF7qZj2B9HQO5721kpAGaB1fDc9TtxC
	 +wKJQox7kuUoDQFMMN/pMWr1+jAVXyxsvjEaovyJ6kUb7GPpXWDAQUSuH+HZghny/+T4M
	 gQ4dBvcTTk5uJVe+awon/20W3UrH0RQdN8GSAop5r9iay83wJCquknPrxmEZp3re6P3Jd
	 D+TqBrzVA/zfQsw7oVqJkGOyas3dGl54Mj7b8TVB3SdqtIDqm+64Kx+D+cUvxSwQ+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008042;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rjJryfZOqiTuR0VNKkixiDce8X1ZB9BAOr29Wl9BR0Q=;
	b=tra7woWRr4J+w9YtwWM6XmGu8AM9vcwvfzFVfDitVKVwg/V6r3Uux/vR6zdMWcC/5Ppo
	 GPu2wIHcZHxMMAfRfQfQTzXJfto8DJHxJklA+lwLYXiWDHQ+WIt/FUO+KBvj/Fz20XGxY
	 TLeZFFaVHKK0mCEhNKbpg9v8DSrQ7xstBxbcVIk1hL5ktunuRYSydb18WHmr+EGkZQnvo
	 2LNioJEQUvDsjk4hoOmVQUfhzv45rcP69+y+9irYIYI5sf97nW3BSNd6u9nKIuQRhdHaa
	 0Zf9Ps+vbg8eSyX+JewySqozZ1xvcG+UTmJrnYZnrh0ojoQtOV/3VP+8Ii6VJhIr/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DD6606A32C
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 03:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DD6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 23c28fd0ec6b11f19a56ed5b684f684d-20261130
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ecb2cad4-f8ea-4718-85c1-fa1e5a1966af,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:a6e1f23e53a929be4ac7539d6653f530,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 23c28fd0ec6b11f19a56ed5b684f684d-20261130
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1321531050; Mon, 30 Nov 2026 11:07:13 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/6] ntfs: roll back the size update when the attribute lookup fails
Date: Mon, 30 Nov 2026 11:07:04 +0800
Message-Id: <20261130030708.59798-3-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130030708.59798-1-zenghongling@kylinos.cn>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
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

ntfs_enlarge_attribute() truncates the attribute to the end of the
write before looking it up again, because the truncation can move the
attribute to a different mft record. If the lookup fails, the write
fails but the attribute stays extended.

Undo the truncation before returning the error. A resident resize
shrinks the value in place without sleeping on a folio, so it is
safe under mrec_lock. A non-resident shrink has to drop the folios
beyond the old EOF, which cannot happen under mrec_lock: writeback
locks a folio and waits for mrec_lock in
ntfs_write_iomap_begin_non_resident(). Defer it to
ntfs_inode_attr_pwrite(), which releases mrec_lock and follows
ntfs_setattr_size(): truncate_setsize() outside the lock, then
__ntfs_attr_truncate_vfs() under it, after re-checking that no
concurrent write took over the extension. If the rollback fails,
mark the volume and sync i_size with data_size.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
---
 fs/ntfs/inode.c | 129 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 125 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..1fd3e5a72076 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -3849,12 +3849,24 @@ s64 ntfs_inode_attr_pread(struct inode *vi, s64 pos, s64 count, u8 *buf)
 }
 
 static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
-					 struct ntfs_attr_search_ctx *ctx)
+					 struct ntfs_attr_search_ctx *ctx,
+					 bool *deferred_rollback)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct super_block *sb = vi->i_sb;
+	unsigned long flags;
+	s64 old_data_size;
 	int ret;
 
+	/*
+	 * Snapshot the old data_size under size_lock: it is the rollback
+	 * target, the other sizes are updated by ntfs_attr_truncate()
+	 * itself
+	 */
+	read_lock_irqsave(&ni->size_lock, flags);
+	old_data_size = ni->data_size;
+	read_unlock_irqrestore(&ni->size_lock, flags);
+
 	if (pos + count <= ni->initialized_size)
 		return 0;
 
@@ -3864,7 +3876,7 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
 	if (NInoCompressed(ni))
 		return -EOPNOTSUPP;
 
-	if (pos + count > ni->data_size) {
+	if (pos + count > old_data_size) {
 		ret = ntfs_attr_truncate(ni, pos + count);
 		if (ret) {
 			ntfs_debug("Failed to truncate attribute");
@@ -3876,7 +3888,56 @@ static inline int ntfs_enlarge_attribute(struct inode *vi, s64 pos, s64 count,
 				       CASE_SENSITIVE,
 				       0, NULL, 0, ctx);
 		if (ret) {
-			ntfs_error(sb, "Failed to look up attr %#x", ni->type);
+			int rollback_err;
+
+			/*
+			 * The truncation already happened, so undo it
+			 * before returning the error.  A resident resize
+			 * shrinks the value in place, and the conversion
+			 * to non-resident uses FGP_NOWAIT, so it never
+			 * sleeps on a folio under mrec_lock.
+			 */
+			if (NInoNonResident(ni)) {
+				/*
+				 * Dropping the folios beyond the old EOF
+				 * cannot happen under mrec_lock: writeback
+				 * locks a folio and waits for mrec_lock in
+				 * ntfs_write_iomap_begin_non_resident().
+				 * Let the caller roll back with the lock
+				 * released.
+				 */
+				*deferred_rollback = true;
+				ntfs_error(sb, "Failed to look up attr %#x",
+					 ni->type);
+				return ret;
+			}
+			rollback_err = ntfs_attr_truncate(ni, old_data_size);
+			if (rollback_err) {
+				s64 current_data_size;
+
+				/*
+				 * The sizes may be inconsistent now.
+				 * Mark the volume and sync i_size with
+				 * data_size.
+				 */
+				read_lock_irqsave(&ni->size_lock, flags);
+				current_data_size = ni->data_size;
+				read_unlock_irqrestore(&ni->size_lock, flags);
+
+				i_size_write(vi, current_data_size);
+				NVolSetErrors(ni->vol);
+				ntfs_error(sb,
+					"Failed to look up attr %#x and "
+					"roll back the size update: %d",
+					ni->type, rollback_err);
+			} else {
+				/*
+				 * Rollback succeeded, the sizes were updated
+				 * by ntfs_attr_truncate() itself
+				 */
+				ntfs_error(sb, "Failed to look up attr %#x",
+					ni->type);
+			}
 			return ret;
 		}
 	}
@@ -4096,6 +4157,61 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 	return ret ? ret : written;
 }
 
+/*
+ * ntfs_inode_rollback_enlarge - undo the size update that
+ * ntfs_enlarge_attribute() deferred
+ *
+ * Like ntfs_setattr_size(): truncate_setsize() drops the folios
+ * beyond the old EOF with mrec_lock released, then
+ * __ntfs_attr_truncate_vfs() shrinks the attribute under mrec_lock.
+ * The stream ioctl already holds the invalidate lock, so only the
+ * internal attributes take it here.
+ */
+static void ntfs_inode_rollback_enlarge(struct inode *vi,
+		struct ntfs_inode *mrec_ni, s64 new_data_size,
+		s64 old_data_size)
+{
+	struct ntfs_inode *ni = NTFS_I(vi);
+	bool stream = ntfs_inode_is_named_stream(ni);
+	unsigned long flags;
+	s64 current_data_size;
+	int rollback_err = 0;
+
+	if (!stream)
+		filemap_invalidate_lock(vi->i_mapping);
+
+	truncate_setsize(vi, old_data_size);
+
+	mutex_lock(&mrec_ni->mrec_lock);
+	read_lock_irqsave(&ni->size_lock, flags);
+	current_data_size = ni->data_size;
+	read_unlock_irqrestore(&ni->size_lock, flags);
+	if (current_data_size == new_data_size)
+		rollback_err = __ntfs_attr_truncate_vfs(ni, old_data_size,
+				old_data_size);
+	mutex_unlock(&mrec_ni->mrec_lock);
+	if (rollback_err) {
+		/*
+		 * The sizes may be inconsistent now.
+		 * Mark the volume and sync i_size with
+		 * data_size.
+		 */
+		read_lock_irqsave(&ni->size_lock, flags);
+		current_data_size = ni->data_size;
+		read_unlock_irqrestore(&ni->size_lock, flags);
+		i_size_write(vi, current_data_size);
+		NVolSetErrors(ni->vol);
+		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
+				rollback_err);
+	} else if (current_data_size != new_data_size) {
+		/* A concurrent write took over the extension. */
+		i_size_write(vi, current_data_size);
+	}
+
+	if (!stream)
+		filemap_invalidate_unlock(vi->i_mapping);
+}
+
 s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
@@ -4106,6 +4222,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	loff_t old_data_size, old_init_size;
 	s64 ret;
 	bool modified = false;
+	bool deferred_rollback = false;
 
 	WARN_ON(!NInoAttr(ni));
 
@@ -4152,7 +4269,8 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 
 	old_data_size = ni->data_size;
 	old_init_size = ni->initialized_size;
-	ret = ntfs_enlarge_attribute(vi, pos, count, ctx);
+	ret = ntfs_enlarge_attribute(vi, pos, count, ctx,
+				      &deferred_rollback);
 	modified = ni->data_size != old_data_size ||
 		   ni->initialized_size != old_init_size;
 	if (ret)
@@ -4195,6 +4313,9 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	ntfs_attr_put_search_ctx(ctx);
 out_unlock:
 	mutex_unlock(&mrec_ni->mrec_lock);
+	if (deferred_rollback)
+		ntfs_inode_rollback_enlarge(vi, mrec_ni, pos + count,
+					  old_data_size);
 	if (modified && ntfs_inode_is_named_stream(ni))
 		ntfs_stream_update_base_time(base_ni);
 	return ret;
-- 
2.25.1

