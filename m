Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944358;
	b=dr50hSELVn2lQS/dsKusv9ghs3zQwLh7AFJmLEsiFE9z8+eflWa44vkC2W89VscRoFmH
	 9wYAg5vwXHV4+2MUEmTlEDhvAQlHvNWEcw4TI/ZPvab6lk16z6GmRW35+hL6sRAtFg2xI
	 8SXLaw+2AnrOCIIVXOoGC390OWDuejh6F4gShkx4dVOZgCmDGJgVv7VYZN4HnWM1kolFT
	 9/N5zIYVXersR2Qvwn4AAl8dIrRmHttlKpGj5H4g27aF9XHTv+5hKi76Nzw1A+B6z0CAU
	 XPToeCdzrjUyO6W9kdj/MJeTPza1DsDnJOYVG07wyzLB0r3D5F6crpGv7ItDDjHXf4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1K3QCl8JrO1F9hmF4nHL9JL5bAFKSqgr/DMXN87ni+M=;
	b=qVey/ZL3OaL4hUBNwg2dmEhMCQgyoBhHA4n4mvubmTRYYlF9wUnklWWHLG6gGFPAqHju
	 BufdrRPbYYYPLqoipcst+anRR4e5lk+jJVP3eQDpb8OySNlboVuifj+ojMOYEjpPuainY
	 unW0Qiz3cziAREnyAxWAaa7WSVkbTpsxCOadv5NiOdq3n5MJsjVHN6TBh1BT2SBsQijd/
	 DvQYAmoxNeDYnkUNX5ljRvVSiSbVNwVeE/DJQfw4KdB7wZLGYhHXsIe0pqAFiOxbWStkW
	 xpO2QA68WxbnbbfCeTd8WUay++t2b4lF2JWS2PzAeRHbcvY606jUNtq3+21E/dVySBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY4oP5Ho;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455AB606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY4oP5Ho
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944358;
	b=UQpV3vt/Et+LifteY78rCHBuVPKA5nwKS1EgKEUjRSgw/j925JWwsssEmhVSbD9fXv7u
	 uU9k5UkspYcmsf2x++g/tHaBuNK3DtAJ1Sq9gfASfz+SxlMGD1jhSKMZ1i3Z6b+Fx6vP+
	 xHtqbTyXzY+CosvzrbsLoVuw9b3mtGCWQLOUn8FGOJNBeKVnRxFDRvcTQESrFERX7L6yp
	 DtlS7wD3RtMQWcTbxvo9Gww0BID2SPbSxPq1dAOwt7xPNINTDtfvO7yyULETNwHT9TPWi
	 o3DO6wetZ5qFqV+AU/e155zGw6F5edEyNME/bo7ry5DJSMBuzuKBsFoADlmt/9fKpoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1K3QCl8JrO1F9hmF4nHL9JL5bAFKSqgr/DMXN87ni+M=;
	b=2mq4xarV3ljxQpOVezSDZDrLJFxGbXdEGe1us3ZCoNVWjoWgSIOQgGcNb1zvRGiuyng6
	 BvQW4FPbCxBqgVx2mBybmdv46iEEzKF9wDiQk5pNcvK/0JVx5qLp85T+7szzsj7XxeSjS
	 +qlq++YhB2fiIpoOk8b/N2TH0U6EXdVilc93Ym5jOueuqYNH0I0CCoglnAzMbYbVwZSoz
	 cAdlR6iTlRwKM5iH8Z2t1ILQK8W0EeFYLTuHnXTbOiH2JVpPhrVz/VHk4vu5T9JeYdjBO
	 66mdN8DxcfW1nNjdRStTuUggulRKfiPhaqBFGpsEXNpYJ0c5ZmaVGCc3BKMFqJT5O+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 862521F000D9;
	Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944358;
	bh=1K3QCl8JrO1F9hmF4nHL9JL5bAFKSqgr/DMXN87ni+M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dY4oP5HouHYw9qiZMmpY0fCyjI1vEOKoO8Q0sXly7PlLWfBqsIDLr7ZFmzF0LQuyK
	 RE39cor1QA10p1+6w3FuFSP4Sz9mZZxdwc3wOcxLeCeF2XgsDEfrDL4R921Ayjvd4s
	 /5vae5xwh6RBWp/jnTU7RL/4fqh2hdFb557PXqbHR5/3hy7X+KJCFFbf9A/g62aonc
	 ux0aoK4Oks9ZAAD5FwX9+A+bJfQCOzL5HmhNmwsh55NeKl0Q/ppm1hj3mHD/dvhQZQ
	 VsZKMK2KHFL4lsT/dQb769npnuRM7/UllihrGOPt8XmjDjA2+ybMMPlmxJ3orCQ3K0
	 EVnSzdUOrdHjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DCD63567CA;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:16 +0100
Subject: [PATCH v6 5/9] ntfs: do not hold mrec_lock while readdir copies
 names to user space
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-5-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=14383;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Lsb3b0AdR9oc/dNYmY6gNZjLTzHbbpQm+YIYfboK4Mk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEsVfalc3up88Uq7jeCZwvbSh9GUFtnamcO23bR3b/
 ggeWMvfUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIkwT2H4X1H05cXNBOuzDFIM
 zxX11m/bWnH3yIL/jREqUyYd4TnmUMbwzyCs8OShez8b7/KLurGtvHAh70v2pq37L3sIFxhKnpq
 VwQgA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() calls dir_emit() with the directory's mrec_lock held.
When the user buffer is a mapping of a file in the same directory,
a fault on it can deadlock with fsync() of that file:

  getdents64()                       fsync()
  mutex_lock(directory mrec_lock)
                                     mutex_lock(file mrec_lock)
  dir_emit() -> page fault
    mutex_lock(file mrec_lock)
                                     mutex_lock(directory mrec_lock)

Copy the index entries to a buffer under the lock, and emit them after
dropping it. Repeat until dir_emit() stops or the directory ends,
because callers such as ksmbd's caseless lookup call iterate_dir() only
once. The buffer has 8 KiB at first and grows to up to 32 KiB for a call
that needs more.

Looking up the d_type of a reparse point moves out of the lock as well.
It needs the inode, whose eviction can take the directory's mrec_lock.
The directory's i_rwsem keeps the file from being deleted in between.

Continue after the entry that was returned last, instead of from
the next one, which may not be in the buffer. In a damaged index, that
lookup can lead to an earlier place, so check that every entry sorts
after it. The memory for its name is allocated up front, so that running
out of it cannot lose names.

Reading 20000 cached names takes 2.1 ms instead of 1.6 ms with a 32 KiB
user buffer, and 5 ms instead of 4 ms with 4 KiB. A small directory
takes less than 1 us more.

tests/ntfs_readdir_user_buffer.sh in linux-ntfs [1] hangs without this
change and passes with it.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 284 ++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 167 insertions(+), 117 deletions(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index c0853ae2136..f0305af9564 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -683,10 +683,10 @@ static inline int ntfs_filldir(struct ntfs_volume *vol,
 }
 
 struct ntfs_file_private {
-	void *key;
-	__le16 key_length;
 	bool end_in_iterate;
 	loff_t curr_pos;
+	u32 key_length;
+	struct file_name_attr key;
 };
 
 struct ntfs_index_ra {
@@ -745,7 +745,22 @@ static int ntfs_ia_blocks_readahead(struct ntfs_inode *ia_ni, loff_t pos)
 	return 0;
 }
 
-static int ntfs_readdir(struct file *file, struct dir_context *actor)
+/*
+ * ntfs_readdir_fill - copy index entries of a directory to a buffer
+ * @file:	open directory
+ * @actor:	position to start at, set to that of the first entry copied
+ * @buf:	buffer to copy to
+ * @size:	size of @buf
+ * @used:	number of bytes copied
+ * @readahead:	read ahead the rest of the index
+ *
+ * dir_emit() can fault on the user buffer. A fault takes the mmap_lock and,
+ * when the buffer maps a file, the mrec_lock of that file, and both are taken
+ * before the mrec_lock of a directory elsewhere. So only copy the entries under
+ * the mrec_lock, and let ntfs_readdir() emit them without it.
+ */
+static int ntfs_readdir_fill(struct file *file, struct dir_context *actor,
+			     u8 *buf, int size, int *used, bool readahead)
 {
 	struct inode *vdir = file_inode(file);
 	struct super_block *sb = vdir->i_sb;
@@ -753,11 +768,10 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	struct ntfs_attr_search_ctx *ctx = NULL;
 	struct ntfs_index_context *ictx = NULL;
-	u8 *name;
 	struct index_root *ir;
 	struct index_entry *next = NULL;
-	struct ntfs_file_private *private = NULL;
-	int err = 0;
+	struct ntfs_file_private *private = file->private_data;
+	int err = 0, len;
 	loff_t ie_pos = 2; /* initialize it with dot and dotdot size */
 	struct ntfs_index_ra *nir = NULL;
 	unsigned long index;
@@ -765,52 +779,16 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	struct file_ra_state *ra;
 	unsigned int nofs_flags;
 
-	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
-			ndir->mft_no, actor->pos);
-
-	if (file->private_data) {
-		private = file->private_data;
-
-		if (actor->pos != private->curr_pos) {
-			/*
-			 * If actor->pos is different from the previous passed
-			 * one, Discard the private->key and fill dirent buffer
-			 * with linear lookup.
-			 */
-			kfree(private->key);
-			private->key = NULL;
-			private->end_in_iterate = false;
-		} else if (private->end_in_iterate) {
-			kfree(private->key);
-			kfree(file->private_data);
-			file->private_data = NULL;
-			return 0;
-		}
-	}
-
-	/* Emulate . and .. for all directories. */
-	if (!dir_emit_dots(file, actor))
-		return 0;
-
-	/*
-	 * Allocate a buffer to store the current name being processed
-	 * converted to format determined by current NLS.
-	 */
-	name = kmalloc(NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1, GFP_NOFS);
-	if (unlikely(!name))
-		return -ENOMEM;
-
+	*used = 0;
 	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
 	/*
 	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
 	 * is still dirty. Keep every allocation made under the lock out of the
-	 * filesystem, including those of the readahead below and of the page
-	 * faults when ntfs_filldir() copies names to the user buffer.
+	 * filesystem, including those of the readahead below.
 	 */
 	nofs_flags = memalloc_nofs_save();
 	ictx = ntfs_index_ctx_get(ndir, I30, 4);
 	if (!ictx) {
-		kfree(name);
 		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
 		return -ENOMEM;
@@ -818,7 +796,6 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 
 	ra = kzalloc_obj(struct file_ra_state, GFP_NOFS);
 	if (!ra) {
-		kfree(name);
 		ntfs_index_ctx_put(ictx);
 		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
@@ -826,22 +803,21 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	}
 	file_ra_state_init(ra, vol->mft_ino->i_mapping);
 
-	if (private && private->key) {
+	if (private->key_length) {
 		/*
 		 * Find index witk private->key using ntfs_index_lookup()
 		 * instead of linear index lookup.
 		 */
-		err = ntfs_index_lookup(private->key,
-					le16_to_cpu(private->key_length),
+		err = ntfs_index_lookup(&private->key, private->key_length,
 					ictx);
 		if (!err || err == -ENOENT) {
 			next = ictx->entry;
 			/*
-			 * If the entry was deleted after the previous call,
-			 * this is the one that followed it, or the end of
+			 * Go on after the key. If its entry was deleted, this
+			 * is already the one that followed it, or the end of
 			 * an index block.
 			 */
-			if (next->flags & INDEX_ENTRY_END) {
+			if (!err || (next->flags & INDEX_ENTRY_END)) {
 				next = ntfs_index_next(next, ictx);
 				if (IS_ERR_OR_NULL(next)) {
 					err = next ? PTR_ERR(next) : -ENOENT;
@@ -855,7 +831,8 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			 */
 			ie_pos = private->curr_pos;
 
-			if (actor->pos > vol->mft_record_size && ictx->ia_ni) {
+			if (readahead && actor->pos > vol->mft_record_size &&
+			    ictx->ia_ni) {
 				err = ntfs_ia_blocks_readahead(ictx->ia_ni, actor->pos);
 				if (err)
 					goto out;
@@ -865,13 +842,6 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		} else {
 			goto out;
 		}
-	} else if (!private) {
-		private = kzalloc_obj(struct ntfs_file_private);
-		if (!private) {
-			err = -ENOMEM;
-			goto out;
-		}
-		file->private_data = private;
 	}
 
 	ctx = ntfs_attr_get_search_ctx(ndir, NULL);
@@ -956,7 +926,30 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 			continue;
 		}
 
-		actor->pos = ie_pos;
+		/*
+		 * In a damaged index, the lookup of the key can lead to an
+		 * earlier place. Going on from there would return the same
+		 * names again, maybe forever.
+		 */
+		if (private->key_length &&
+		    ntfs_collate(vol, COLLATION_FILE_NAME, &private->key,
+				 private->key_length, &next->key,
+				 le16_to_cpu(next->key_length)) >= 0) {
+			ntfs_error(sb, "Index of directory inode %llu is not sorted.",
+				   ndir->mft_no);
+			err = -EIO;
+			goto out;
+		}
+
+		len = le16_to_cpu(next->length);
+		if (len > size - *used) {
+			/* Not even one entry fits: its length is damaged. */
+			if (!*used)
+				err = -EIO;
+			goto out;
+		}
+		if (!*used)
+			actor->pos = ie_pos;
 
 		index = ntfs_mft_no_to_pidx(vol,
 				MREF_LE(next->data.dir.indexed_file));
@@ -1011,55 +1004,12 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		}
 
 filldir:
-		/* Submit the name to the filldir callback. */
-		err = ntfs_filldir(vol, ndir, NULL, next, name, actor);
-		if (err) {
-			private = file->private_data;
-			/*
-			 * In a damaged index this key may not sort after the
-			 * one that this call started from. Looking it up would
-			 * then return the same names again, forever.
-			 */
-			if (private->key) {
-				int rc = ntfs_collate(vol, COLLATION_FILE_NAME,
-						      private->key,
-						      le16_to_cpu(private->key_length),
-						      &next->key,
-						      le16_to_cpu(next->key_length));
-
-				if (rc > 0 || (!rc && ie_pos > private->curr_pos)) {
-					ntfs_error(sb,
-						   "Index of directory inode %llu is not sorted.",
-						   ndir->mft_no);
-					err = 0;
-					break;
-				}
-			}
-			/*
-			 * Store index key value to file private_data to start
-			 * from current index offset on next round.
-			 */
-			kfree(private->key);
-			private->key = kmemdup(&next->key.file_name,
-					le16_to_cpu(next->key_length),
-					GFP_KERNEL);
-			if (!private->key) {
-				err = -ENOMEM;
-				goto out;
-			}
-
-			private->key_length = next->key_length;
-			break;
-		}
-		ie_pos += le16_to_cpu(next->length);
+		memcpy(buf + *used, next, len);
+		*used += len;
+		ie_pos += len;
 	}
 
-	if (!err)
-		private->end_in_iterate = true;
-	else
-		err = 0;
-
-	private->curr_pos = actor->pos = ie_pos;
+	private->end_in_iterate = true;
 out:
 	while (!RB_EMPTY_ROOT(&ra_root)) {
 		struct ntfs_index_ra *cnir;
@@ -1075,14 +1025,10 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	}
 
 	if (err) {
-		if (private) {
-			private->curr_pos = actor->pos;
-			private->end_in_iterate = true;
-		}
+		private->end_in_iterate = true;
 		err = 0;
 	}
 	ntfs_index_ctx_put(ictx);
-	kfree(name);
 	kfree(nir);
 	kfree(ra);
 	memalloc_nofs_restore(nofs_flags);
@@ -1090,6 +1036,113 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	return err;
 }
 
+static int ntfs_readdir(struct file *file, struct dir_context *actor)
+{
+	struct ntfs_inode *ndir = NTFS_I(file_inode(file));
+	struct ntfs_file_private *private = file->private_data;
+	struct index_entry *ie, *last;
+	struct file_name_attr *fn;
+	int err, size = SZ_8K, limit, used, i;
+	bool stop = false, first = true;
+	u8 *name, *buf, *new_buf;
+
+	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
+			ndir->mft_no, actor->pos);
+
+	if (private) {
+		if (actor->pos != private->curr_pos) {
+			/*
+			 * If actor->pos is different from the previous passed
+			 * one, Discard the private->key and fill dirent buffer
+			 * with linear lookup.
+			 */
+			private->key_length = 0;
+			private->end_in_iterate = false;
+		} else if (private->end_in_iterate) {
+			kfree(file->private_data);
+			file->private_data = NULL;
+			return 0;
+		}
+	}
+
+	/* Emulate . and .. for all directories. */
+	if (!dir_emit_dots(file, actor))
+		return 0;
+
+	/*
+	 * Allocate a buffer to store the current name being processed
+	 * converted to format determined by current NLS.
+	 */
+	name = kmalloc(NTFS_MAX_NAME_LEN * NLS_MAX_CHARSET_SIZE + 1, GFP_NOFS);
+	if (unlikely(!name))
+		return -ENOMEM;
+
+	buf = kmalloc(size, GFP_KERNEL);
+	if (!buf) {
+		kfree(name);
+		return -ENOMEM;
+	}
+
+	if (!private) {
+		private = kzalloc_flex(*private, key.file_name, NTFS_MAX_NAME_LEN);
+		if (!private) {
+			err = -ENOMEM;
+			goto out;
+		}
+		file->private_data = private;
+	}
+
+	/* Some callers call only once, so go on until @actor stops or the end. */
+	while (1) {
+		/* An entry is up to four times as large as its struct dirent. */
+		limit = size;
+		if (actor->count > 0)
+			limit = min(4LL * actor->count + SZ_1K, size);
+		err = ntfs_readdir_fill(file, actor, buf, limit, &used, first);
+		first = false;
+
+		for (i = 0, last = NULL; i < used; i += le16_to_cpu(ie->length)) {
+			ie = (struct index_entry *)(buf + i);
+			stop = ntfs_filldir(ndir->vol, ndir, NULL, ie, name, actor);
+			if (stop) {
+				private->end_in_iterate = false;
+				break;
+			}
+			actor->pos += le16_to_cpu(ie->length);
+			last = ie;
+		}
+
+		/* Go on after the last entry. */
+		if (last) {
+			fn = &last->key.file_name;
+			private->key_length = struct_size(fn, file_name,
+							  fn->file_name_length);
+			private->key.file_name_length = fn->file_name_length;
+			/* A key in this namespace can have any character. */
+			private->key.file_name_type = FILE_NAME_POSIX;
+			memcpy(private->key.file_name, fn->file_name,
+			       fn->file_name_length * sizeof(__le16));
+		}
+		private->curr_pos = actor->pos;
+		if (err || stop || private->end_in_iterate)
+			break;
+
+		if (size < SZ_32K) {
+			new_buf = kmalloc(2 * size, GFP_KERNEL | __GFP_NORETRY |
+					  __GFP_NOWARN);
+			if (new_buf) {
+				kfree(buf);
+				buf = new_buf;
+				size *= 2;
+			}
+		}
+	}
+out:
+	kfree(buf);
+	kfree(name);
+	return err;
+}
+
 int ntfs_check_empty_dir(struct ntfs_inode *ni, struct mft_record *ni_mrec)
 {
 	struct ntfs_attr_search_ctx *ctx;
@@ -1154,11 +1207,8 @@ static int ntfs_dir_open(struct inode *vi, struct file *filp)
 
 static int ntfs_dir_release(struct inode *vi, struct file *filp)
 {
-	if (filp->private_data) {
-		kfree(((struct ntfs_file_private *)filp->private_data)->key);
-		kfree(filp->private_data);
-		filp->private_data = NULL;
-	}
+	kfree(filp->private_data);
+	filp->private_data = NULL;
 	return 0;
 }
 

-- 
2.56.1


