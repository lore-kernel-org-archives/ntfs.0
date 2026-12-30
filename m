Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625739;
	b=rxhSPxbjLa5eW6KEhMKDUdE+Nh7GkPJZqJrNJo7+TxHeOjurI1pasj53midEE+odGkZZ
	 gr6KE1DyNRTrGp8h+OQC7kwCB+DkK3Xsxo6sxtXjr+2tAkMR62kqKw6gadHZEUowEb+u6
	 8dvbzxYRO1iBHs2PWfHYLSJodPvfsGbBmZKd4mgN//ZDJsI47eNp5IfpIk96+sMY2bls2
	 xKIUQAp/TQlRtyuPrd2KYS7tnixaeFHgu4CJDPvBQBdLUBfQB/tx5o69e1YN0fA0602X5
	 u+eGgDqD+J8xNvR2jfBZCIwBjpKj1NYlKCpUtYpyUc6YcTYCUdM80XKhrq12goec4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=djpCvu4ts+bTfXahtxy707WYypzBOAC1WgiB+mpx2GE=;
	b=njXA2/3tPrmZYSTr6KPrmtauCq6R0QE3GcMR3EqaR8xT26nxSQg7VaZwhsdSZIirk3pC
	 9ZkMSSbACphh0Y2ZraKcfS0r87uVch01gPl7qj3r/3KDqZnQ48XZBe5yW7CPNTucqY8Qj
	 RpJYYsE9W4Nl348KHXrsCin/Y+u3BY1UW2V0vn2pVpBh8X2D9agM9iNOPPPBZJ6GnPOaM
	 0nlCOq6jZr6sTjAilQCYvaXAfl9stEZ4WS3Ii08esR2l4Gx8gDD7BB1VYeFWn6YqJgj9P
	 O+UYx/xG+nPd63S+oKTk4f2F9fr2ei6gvvLgegoaN+7by8BzJbmKCAGbY5O0/0q4N+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbyuEgqp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70660606A699
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 10:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbyuEgqp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18EDC1F000E7;
	Wed, 30 Dec 2026 10:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625739;
	bh=djpCvu4ts+bTfXahtxy707WYypzBOAC1WgiB+mpx2GE=;
	h=From:To:Cc:Subject:Date;
	b=LbyuEgqpdnu9BOLfyI+9At4mLwRzpp+MBhW2kZTy4c+vtqTxcbW/YBF3huv7Ssyv2
	 5zVEL98tv8V8y7Ag3BWkKgS6rFeOAmTSSfrcTFNC6x2iYqWs2x+E8Hw/XCmV6odPZq
	 BJAgvSep02gCnh+Pfp64RAGi+1DkKJb77R88MVWWRq9Tm2a2FNdlQGlsSzbilfXt9q
	 k9ih9gK3Q/ugUntG9NZrQtFjJ/zXv0z2EknMLmDAxgukVLwToN+iOddLw+qwqI0oTk
	 NJ9jdzv0mgu6NGdQjFgq7FFu7kUz9QvOYFgewascltmRGQkZeqqvB9jGRTAh3w/gi0
	 ic23WsIiVGfiA==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	stable@kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH] ntfs: lock named streams and base inodes in rename order
Date: Wed, 30 Dec 2026 19:15:25 +0900
Message-Id: <20261230101525.7293-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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

With streams_interface=windows, truncate("file:stream", 0) can hold
the stream's i_rwsem and wait for the base inode's i_rwsem. If the
base inode has the lower address, rename("file", "file:stream") locks
it first and waits for the stream. This deadlocks in vfs_rename()
before ntfs_rename() can return -EOPNOTSUPP.

Follow VFS rename order for ioctl writes, fallocate and truncate. Lock
regular files by inode address and directories before their streams.
In ->write_iter(), hold both locks through privilege removal to keep
the append offset stable.

The VFS calls ->setattr() with the stream locked. If the base comes
first and inode_trylock() fails, drop the stream lock and lock both
inodes in order. Claim the stream afterwards so unlink can finish
while setattr waits.

Unlink already holds the stream lock. Update base timestamps under
the MFT record lock to avoid the same lock inversion. Sample implicit
times under that lock so setattr cannot overwrite newer timestamps
from unlink.

Use the locked base inode for permission and set-ID checks. Check the
stream format and size before changing base metadata. Limit
posix_acl_chmod() to mode changes so stream truncation cannot clear
SGID on directories with extended access ACLs.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Cc: stable@kernel.org
Reported-by: Wahid Khan <wahidzk0091@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/ea.c           |  30 +++---
 fs/ntfs/file.c         | 113 +++++++++++++++------
 fs/ntfs/inode.c        |  24 ++++-
 fs/ntfs/inode.h        |   4 +
 fs/ntfs/named_stream.c | 218 +++++++++++++++++++++++++----------------
 fs/ntfs/namei.c        |  18 ++--
 fs/ntfs/stream.h       |   6 +-
 7 files changed, 266 insertions(+), 147 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index c3066941f37c..442404be6a73 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -977,6 +977,7 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 		if (err)
 			goto out;
 
+		mutex_lock(&ni->mrec_lock);
 		if ((ni->flags ^ fattr) & FILE_ATTR_READONLY) {
 			if (fattr & FILE_ATTR_READONLY)
 				inode->i_mode &= ~0222;
@@ -986,21 +987,19 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 		if (ni->flags != fattr) {
 			ni->flags = fattr;
 			NInoSetFileNameDirty(ni);
-			mark_inode_dirty(inode);
 		}
-		err = 0;
-		goto out;
+		goto out_unlock;
 	}
 
 	mutex_lock(&ni->mrec_lock);
 	err = ntfs_set_ea(inode, name, strlen(name), value, size, flags, NULL);
-	mutex_unlock(&ni->mrec_lock);
-
-out:
-	if (!err) {
+out_unlock:
+	if (!err)
 		inode_set_ctime_current(inode);
+	mutex_unlock(&ni->mrec_lock);
+	if (!err)
 		mark_inode_dirty(inode);
-	}
+out:
 	return err;
 }
 
@@ -1148,8 +1147,6 @@ static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 	err = ntfs_set_ea(inode, name, name_len, value, size, flags, NULL);
 	if (!err)
 		acl_committed = true;
-out_unlock:
-	mutex_unlock(&NTFS_I(inode)->mrec_lock);
 	if (err == -ENODATA && !size)
 		err = 0; /* Removing non existed xattr. */
 	if (!err) {
@@ -1157,7 +1154,6 @@ static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 		umode_t old_mode = inode->i_mode;
 
 		inode->i_mode = mode;
-		mutex_lock(&NTFS_I(inode)->mrec_lock);
 		err = ntfs_ea_set_wsl_inode(inode, 0, &ea_size, NTFS_EA_MODE);
 		if (err) {
 			if (acl_committed) {
@@ -1192,18 +1188,18 @@ static noinline int ntfs_set_acl_ex(const struct mnt_idmap *idmap,
 						   undo_err);
 				}
 			}
-			mutex_unlock(&NTFS_I(inode)->mrec_lock);
 			inode->i_mode = old_mode;
-			goto out;
+			goto out_unlock;
 		}
-		mutex_unlock(&NTFS_I(inode)->mrec_lock);
-
-		set_cached_acl(inode, type, acl);
 		inode_set_ctime_current(inode);
+	}
+out_unlock:
+	mutex_unlock(&NTFS_I(inode)->mrec_lock);
+	if (!err) {
+		set_cached_acl(inode, type, acl);
 		mark_inode_dirty(inode);
 	}
 
-out:
 	kfree(old_value);
 	kfree(value);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index ab3cf142a005..7d6540a1b430 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -267,12 +267,14 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	mutex_lock(&ni->mrec_lock);
 	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	if (!err) {
+		inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+		inode_set_ctime_current(vi);
+	}
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
-	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
 }
@@ -485,19 +487,10 @@ void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to)
 	folio_put(folio);
 }
 
-int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
+/* Check stream size before applying shared metadata to the base. */
+int ntfs_check_stream_size(struct inode *vi, loff_t size)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
-	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
-	bool stream = ntfs_inode_is_named_stream(ni);
-	int err;
-	loff_t old_size = vi->i_size;
-
-	if (stream) {
-		err = ntfs_emergency_state(ni->vol);
-		if (err)
-			return err;
-	}
 
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
 		ntfs_warning(
@@ -507,9 +500,16 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 		return -EOPNOTSUPP;
 	}
 
-	err = inode_newsize_ok(vi, attr->ia_size);
-	if (err)
-		return err;
+	return inode_newsize_ok(vi, size);
+}
+
+int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
+{
+	struct ntfs_inode *ni = NTFS_I(vi);
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
+	bool stream = ntfs_inode_is_named_stream(ni);
+	int err;
+	loff_t old_size = vi->i_size;
 
 	inode_dio_wait(vi);
 
@@ -519,6 +519,10 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 	 * updates below have completed.
 	 */
 	if (stream) {
+		err = ntfs_emergency_state(ni->vol);
+		if (err)
+			return err;
+
 		filemap_invalidate_lock(vi->i_mapping);
 		err = filemap_write_and_wait(vi->i_mapping);
 		if (err)
@@ -564,7 +568,7 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 out_unlock_mapping:
 	filemap_invalidate_unlock(vi->i_mapping);
 	if (!err && stream)
-		ntfs_stream_update_base_time(base_ni);
+		ntfs_update_mctime(VFS_I(base_ni));
 
 	return err;
 }
@@ -585,6 +589,7 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	unsigned int ia_valid = attr->ia_valid;
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_volume *vol = ni->vol;
+	struct timespec64 now;
 
 	err = ntfs_emergency_state(vol);
 	if (err)
@@ -611,9 +616,19 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		ia_valid |= ATTR_MTIME | ATTR_CTIME;
 	}
 
+	/* Stream removal may have advanced the times since notify_change(). */
+	mutex_lock(&ni->mrec_lock);
+	now = current_time(vi);
+	if (!(ia_valid & ATTR_ATIME_SET))
+		attr->ia_atime = now;
+	if (!(ia_valid & ATTR_MTIME_SET))
+		attr->ia_mtime = now;
+	if (!(ia_valid & ATTR_CTIME_SET))
+		attr->ia_ctime = now;
 	setattr_copy(idmap, vi, attr);
+	mutex_unlock(&ni->mrec_lock);
 
-	if (vol->sb->s_flags & SB_POSIXACL && !S_ISLNK(vi->i_mode)) {
+	if ((ia_valid & ATTR_MODE) && IS_POSIXACL(vi) && !S_ISLNK(vi->i_mode)) {
 		err = posix_acl_chmod(idmap, dentry, vi->i_mode);
 		if (err)
 			goto out;
@@ -1096,6 +1111,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct inode *vi = file->f_mapping->host;
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_volume *vol = ni->vol;
+	bool base_locked = false;
 	ssize_t ret;
 	ssize_t count;
 	loff_t pos, end;
@@ -1121,8 +1137,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock(vi))
 			return -EAGAIN;
-	} else
+	} else if (ntfs_inode_is_named_stream(ni)) {
+		/* Keep the append offset stable through privilege removal. */
+		ntfs_stream_lock_pair(vi);
+		base_locked = true;
+	} else {
 		inode_lock(vi);
+	}
 
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
@@ -1144,6 +1165,10 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	err = ntfs_file_modified(iocb);
+	if (base_locked) {
+		ntfs_stream_unlock_base(vi);
+		base_locked = false;
+	}
 	if (err) {
 		ret = err;
 		goto out_lock;
@@ -1218,6 +1243,8 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ntfs_write_rollback(iocb, ret, pos, end, old_init_size,
 				    old_data_size, old_alloc_size);
 out_lock:
+	if (base_locked)
+		ntfs_stream_unlock_base(vi);
 	inode_unlock(vi);
 	if (ret > 0)
 		ret = generic_write_sync(iocb, ret);
@@ -1750,17 +1777,18 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (err)
 		return err;
 
-	inode_lock(vi);
+	if (stream)
+		ntfs_stream_lock_pair(vi);
+	else
+		inode_lock(vi);
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
-		inode_unlock(vi);
-		return -EOPNOTSUPP;
+		err = -EOPNOTSUPP;
+		goto out_unlock;
 	}
 	if (stream) {
 		err = ntfs_stream_validate_for_mutation(vi, false);
-		if (err) {
-			inode_unlock(vi);
-			return err;
-		}
+		if (err)
+			goto out_unlock;
 	}
 	old_size = i_size_read(vi);
 
@@ -1800,15 +1828,14 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	filemap_invalidate_unlock(vi->i_mapping);
 
 	if (!err) {
-		if (stream) {
-			ntfs_stream_update_base_time(base_ni);
-		} else {
+		if (!stream)
 			NInoSetFileNameDirty(ni);
-			inode_set_mtime_to_ts(vi, inode_set_ctime_current(vi));
-			mark_inode_dirty(vi);
-		}
+		ntfs_update_mctime(VFS_I(base_ni));
 	}
 
+out_unlock:
+	if (stream)
+		ntfs_stream_unlock_base(vi);
 	inode_unlock(vi);
 	return err;
 }
@@ -1831,7 +1858,29 @@ const struct file_operations ntfs_file_ops = {
 	.setlease	= generic_setlease,
 };
 
+/* Stream removal can update the base timestamps without i_rwsem. */
+static int ntfs_file_update_time(struct inode *inode, enum fs_update_time type,
+				 unsigned int flags)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	int err;
+
+	if (type != FS_UPD_CMTIME)
+		return generic_update_time(inode, type, flags);
+
+	if (flags & IOCB_NOWAIT) {
+		if (!mutex_trylock(&ni->mrec_lock))
+			return -EAGAIN;
+	} else {
+		mutex_lock(&ni->mrec_lock);
+	}
+	err = generic_update_time(inode, type, flags);
+	mutex_unlock(&ni->mrec_lock);
+	return err;
+}
+
 const struct inode_operations ntfs_file_inode_ops = {
+	.update_time	= ntfs_file_update_time,
 	.setattr	= ntfs_setattr,
 	.getattr	= ntfs_getattr,
 	.fileattr_get	= ntfs_fileattr_get,
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 33b23d66a99b..467c86800228 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -536,6 +536,7 @@ void __ntfs_init_inode(struct super_block *sb, struct ntfs_inode *ni)
 	rwlock_init(&ni->size_lock);
 	ni->initialized_size = ni->allocated_size = 0;
 	ni->seq_no = 0;
+	ni->stream_base_locked = false;
 	atomic_set(&ni->count, 1);
 	ni->vol = NTFS_SB(sb);
 	atomic_set(&ni->stream_open_count, 0);
@@ -2710,22 +2711,35 @@ int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 	return err;
 }
 
+/* Serialize with stream updates and removal on the same MFT record. */
+void ntfs_update_mctime(struct inode *vi)
+{
+	struct ntfs_inode *ni = NTFS_I(vi);
+
+	lockdep_assert_held_write(&vi->i_rwsem);
+	mutex_lock(&ni->mrec_lock);
+	inode_set_mtime_to_ts(vi, inode_set_ctime_current(vi));
+	mutex_unlock(&ni->mrec_lock);
+	mark_inode_dirty(vi);
+}
+
 int ntfs_truncate_vfs(struct inode *vi, loff_t new_size, loff_t i_size)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
+	bool stream = ntfs_inode_is_named_stream(ni);
 	int err;
 
 	mutex_lock(&mrec_ni->mrec_lock);
 	err = __ntfs_attr_truncate_vfs(ni, new_size, i_size);
+	if (err >= 0 && !stream)
+		inode_set_mtime_to_ts(vi, inode_set_ctime_current(vi));
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err < 0)
 		return err;
 
-	if (ntfs_inode_is_named_stream(ni))
+	if (stream)
 		ntfs_stream_update_base_time(mrec_ni);
-	else
-		inode_set_mtime_to_ts(vi, inode_set_ctime_current(vi));
 	return 0;
 }
 
@@ -4258,7 +4272,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	if (ntfs_inode_is_named_stream(ni))
 		ntfs_stream_put(vi);
 	if (modified && ntfs_inode_is_named_stream(ni))
-		ntfs_stream_update_base_time(base_ni);
+		ntfs_update_mctime(VFS_I(base_ni));
 	return ret;
 
 out_ctx:
@@ -4266,7 +4280,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 out_unlock:
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (modified && ntfs_inode_is_named_stream(ni))
-		ntfs_stream_update_base_time(base_ni);
+		ntfs_update_mctime(VFS_I(base_ni));
 	return ret;
 }
 
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846..017873f5cd61 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -30,6 +30,8 @@ enum ntfs_inode_mutex_lock_class {
  * @flags: Flags describing the file. (Copy from STANDARD_INFORMATION).
  * @mft_no: Number of the mft record / inode.
  * @seq_no: Sequence number of the mft record.
+ * @stream_base_locked: Stream writer holds both inode locks. Protected by
+ *   the stream inode's i_rwsem.
  * @count: Inode reference count for book keeping.
  * @vol: Pointer to the ntfs volume of this inode.
  *
@@ -103,6 +105,7 @@ struct ntfs_inode {
 	__le32 flags;
 	u64 mft_no;
 	u16 seq_no;
+	bool stream_base_locked;
 	atomic_t count;
 	struct ntfs_volume *vol;
 	__le32 type;
@@ -354,6 +357,7 @@ struct ntfs_inode *ntfs_new_extent_inode(struct super_block *sb, u64 mft_no);
 void ntfs_clear_extent_inode(struct ntfs_inode *ni);
 int ntfs_read_inode_mount(struct inode *vi);
 int ntfs_show_options(struct seq_file *sf, struct dentry *root);
+void ntfs_update_mctime(struct inode *vi);
 int ntfs_truncate_vfs(struct inode *vi, loff_t new_size, loff_t i_size);
 
 int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index e3e745556ce7..4cb02f785667 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -71,6 +71,7 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	if (!ntfs_inode_is_named_stream(ni) || ni->nr_extents != -1)
 		return;
 
+	lockdep_assert_held(&ni->ext.base_ntfs_ino->mrec_lock);
 	base_vi = VFS_I(ni->ext.base_ntfs_ino);
 	vi->i_uid = base_vi->i_uid;
 	vi->i_gid = base_vi->i_gid;
@@ -82,11 +83,32 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	vi->i_generation = base_vi->i_generation;
 }
 
-/* Caller must hold the base inode's i_rwsem. */
-static void ntfs_stream_set_base_time(struct inode *base_vi)
+/*
+ * Follow VFS rename ordering. Directory streams are regular files, so
+ * their base directory always comes first. The stream lock protects
+ * stream_base_locked across ->setattr calls from file_modified().
+ */
+void ntfs_stream_lock_pair(struct inode *inode)
 {
-	inode_set_mtime_to_ts(base_vi, inode_set_ctime_current(base_vi));
-	mark_inode_dirty(base_vi);
+	struct ntfs_inode *ni = NTFS_I(inode);
+	struct inode *base_vi = VFS_I(ni->ext.base_ntfs_ino);
+
+	if (S_ISDIR(base_vi->i_mode)) {
+		inode_lock_nested(base_vi, I_MUTEX_CHILD);
+		inode_lock(inode);
+	} else {
+		lock_two_nondirectories(inode, base_vi);
+	}
+	ni->stream_base_locked = true;
+}
+
+void ntfs_stream_unlock_base(struct inode *inode)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	ni->stream_base_locked = false;
+	inode_unlock(VFS_I(ni->ext.base_ntfs_ino));
 }
 
 /*
@@ -100,33 +122,14 @@ void ntfs_stream_update_base_time(struct ntfs_inode *base_ni)
 {
 	struct inode *base_vi = VFS_I(base_ni);
 
-	inode_lock_nested(base_vi, I_MUTEX_PARENT);
-	ntfs_stream_set_base_time(base_vi);
+	if (S_ISDIR(base_vi->i_mode))
+		inode_lock_nested(base_vi, I_MUTEX_CHILD);
+	else
+		inode_lock(base_vi);
+	ntfs_update_mctime(base_vi);
 	inode_unlock(base_vi);
 }
 
-/*
- * ntfs_update_base_time_for_dir() - Update base timestamps from
- * a directory operation
- * @base_ni: base inode containing the stream attribute
- * @locked_dir: parent directory locked by the VFS, or NULL
- *
- * The VFS already holds @locked_dir's i_rwsem for create and unlink. Avoid
- * recursively acquiring it when the base inode is that directory itself.
- */
-static void ntfs_update_base_time_for_dir(struct ntfs_inode *base_ni,
-					  struct inode *locked_dir)
-{
-	struct inode *base_vi = VFS_I(base_ni);
-
-	if (base_vi != locked_dir) {
-		ntfs_stream_update_base_time(base_ni);
-		return;
-	}
-
-	ntfs_stream_set_base_time(base_vi);
-}
-
 /*
  * ntfs_stream_inode_validate() - Validate a named-stream inode
  * @vi: stream inode to validate
@@ -686,7 +689,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 		}
 		mutex_unlock(&base_ni->mrec_lock);
 		if (stream_created)
-			ntfs_update_base_time_for_dir(base_ni, dir);
+			ntfs_stream_update_base_time(base_ni);
 		if (!IS_ERR(stream_vi))
 			iput(stream_vi);
 		if (rollback_vi)
@@ -696,7 +699,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 	}
 	mutex_unlock(&base_ni->mrec_lock);
 	if (stream_created)
-		ntfs_update_base_time_for_dir(base_ni, dir);
+		ntfs_stream_update_base_time(base_ni);
 	iput(base_vi);
 	return stream_vi;
 
@@ -753,7 +756,7 @@ int ntfs_unlink_named_stream(struct inode *dir, struct dentry *dentry)
 	 * file write access. The shared helper enforces NTFS delete restrictions.
 	 */
 	err = ntfs_remove_named_stream(NTFS_I(base_vi), stream_name,
-			stream_len, dentry->d_inode, dir);
+			stream_len, dentry->d_inode);
 
 out_iput:
 	iput(base_vi);
@@ -879,6 +882,57 @@ static int ntfs_stream_getattr(const struct mnt_idmap *idmap,
 	return 0;
 }
 
+/*
+ * VFS enters ->setattr with the stream locked. If the base comes first
+ * and is busy, the dentry pins the stream and the stream pins its base
+ * while we drop the stream lock. The base inode is authoritative for
+ * permissions, which are checked under its lock after this returns.
+ */
+static void ntfs_stream_lock_for_setattr(struct inode *inode)
+{
+	struct inode *base_vi = VFS_I(NTFS_I(inode)->ext.base_ntfs_ino);
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (!S_ISDIR(base_vi->i_mode) && inode < base_vi) {
+		inode_lock_nested(base_vi, I_MUTEX_NONDIR2);
+		return;
+	}
+	if (inode_trylock(base_vi))
+		return;
+
+	inode_unlock(inode);
+	ntfs_stream_lock_pair(inode);
+}
+
+/* VFS chose the set-ID bits from the cached stream mode. */
+static unsigned int ntfs_stream_setattr_flags(const struct mnt_idmap *idmap,
+					      struct inode *base_vi,
+					      unsigned int valid)
+{
+	if (valid & (ATTR_KILL_SUID | ATTR_KILL_SGID))
+		valid &= ~ATTR_MODE;
+
+	/* Directory SGID controls group inheritance for new children. */
+	if (S_ISDIR(base_vi->i_mode))
+		return valid & ~(ATTR_KILL_SUID | ATTR_KILL_SGID);
+
+	if ((valid & ATTR_SIZE) &&
+	    !(valid & ~(ATTR_FILE | ATTR_SIZE | ATTR_OPEN | ATTR_MTIME |
+			ATTR_CTIME | ATTR_FORCE | ATTR_KILL_SUID |
+			ATTR_KILL_SGID | ATTR_KILL_PRIV))) {
+		int kill = setattr_should_drop_suidgid(idmap, base_vi);
+
+		valid &= ~(ATTR_KILL_SUID | ATTR_KILL_SGID);
+		if (kill)
+			valid |= kill | ATTR_FORCE;
+	} else if ((valid & (ATTR_KILL_SUID | ATTR_FORCE)) == ATTR_KILL_SUID) {
+		/* chown() also picked ATTR_KILL_SGID from the cached mode. */
+		valid &= ~ATTR_KILL_SGID;
+		valid |= setattr_should_drop_sgid(idmap, base_vi);
+	}
+	return valid;
+}
+
 /*
  * Apply size changes to the stream and route shared inode metadata changes to
  * its base inode.
@@ -887,67 +941,55 @@ static int ntfs_stream_setattr_common(const struct mnt_idmap *idmap,
 		struct inode *inode, struct iattr *attr)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
-	struct inode *base_vi = VFS_I(ni->ext.base_ntfs_ino);
-	struct dentry *base_dentry = NULL;
+	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
+	struct inode *base_vi = VFS_I(base_ni);
 	struct iattr base_attr = *attr;
 	int err;
 
+	base_attr.ia_valid = ntfs_stream_setattr_flags(idmap, base_vi, attr->ia_valid);
 	base_attr.ia_valid &= ~ATTR_FILE;
 	base_attr.ia_file = NULL;
-	if (base_attr.ia_valid & (ATTR_KILL_SUID | ATTR_KILL_SGID))
-		base_attr.ia_valid &= ~ATTR_MODE;
-	else if (base_attr.ia_valid & ATTR_MODE)
+	if (base_attr.ia_valid & ATTR_MODE)
 		base_attr.ia_mode = (base_attr.ia_mode & ~S_IFMT) |
 				(base_vi->i_mode & S_IFMT);
 
 	if (attr->ia_valid & ATTR_SIZE) {
 		err = inode_permission(idmap, base_vi, MAY_WRITE);
 		if (err)
-			goto out;
-		if (IS_APPEND(base_vi) || IS_IMMUTABLE(base_vi)) {
-			err = -EPERM;
-			goto out;
-		}
+			return err;
+		if (IS_APPEND(base_vi) || IS_IMMUTABLE(base_vi))
+			return -EPERM;
+
+		/* Check the stream before notify_change() updates the base. */
+		err = ntfs_check_stream_size(inode, attr->ia_size);
+		if (err)
+			return err;
+
 		if (!(ni->vol->vol_flags & VOLUME_IS_DIRTY)) {
 			err = ntfs_set_volume_flags(ni->vol, VOLUME_IS_DIRTY);
 			if (err)
-				goto out;
+				return err;
 		}
 		base_attr.ia_valid &= ~ATTR_SIZE;
 	}
 
-	if ((attr->ia_valid & ATTR_SIZE) || base_attr.ia_valid) {
-		base_dentry = ntfs_stream_base_dentry(inode);
-		if (IS_ERR(base_dentry)) {
-			err = PTR_ERR(base_dentry);
-			base_dentry = NULL;
-			goto out;
-		}
-		inode_lock_nested(base_vi, I_MUTEX_PARENT);
-		err = ntfs_stream_validate_for_mutation(inode, false);
-		if (err) {
-			inode_unlock(base_vi);
-			goto out;
-		}
-		if (base_attr.ia_valid)
-			err = notify_change(idmap, base_dentry, &base_attr,
-					NULL);
-		else
-			err = 0;
-		if (!err)
-			ntfs_stream_inode_refresh(inode);
-		inode_unlock(base_vi);
+	if (base_attr.ia_valid & ~ATTR_FORCE) {
+		struct dentry *base_dentry = ntfs_stream_base_dentry(inode);
+
+		if (IS_ERR(base_dentry))
+			return PTR_ERR(base_dentry);
+		err = notify_change(idmap, base_dentry, &base_attr, NULL);
+		dput(base_dentry);
 		if (err)
-			goto out;
+			return err;
+		mutex_lock(&base_ni->mrec_lock);
+		ntfs_stream_inode_refresh(inode);
+		mutex_unlock(&base_ni->mrec_lock);
 	}
 
 	if (attr->ia_valid & ATTR_SIZE)
-		err = ntfs_setattr_size(inode, attr);
-	else
-		err = 0;
-out:
-	dput(base_dentry);
-	return err;
+		return ntfs_setattr_size(inode, attr);
+	return 0;
 }
 
 /* Hold the stream against unlink while applying VFS setattr operations. */
@@ -956,23 +998,31 @@ static int ntfs_stream_setattr(const struct mnt_idmap *idmap,
 {
 	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(inode);
-	bool claimed = false;
+	bool base_locked = ni->stream_base_locked;
+	bool claim = !(attr->ia_valid & ATTR_FILE);
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!(attr->ia_valid & ATTR_FILE)) {
+	if (!base_locked)
+		ntfs_stream_lock_for_setattr(inode);
+
+	/* Let unlink finish while we wait. Open files already hold the stream. */
+	if (claim)
 		err = ntfs_stream_claim(inode);
-		if (err)
-			return err;
-		claimed = true;
-	}
+	else
+		err = ntfs_stream_validate_for_mutation(inode, false);
+	if (err)
+		goto out_unlock;
 
 	err = ntfs_stream_setattr_common(idmap, inode, attr);
-	if (claimed)
+	if (claim)
 		ntfs_stream_put(inode);
+out_unlock:
+	if (!base_locked)
+		ntfs_stream_unlock_base(inode);
 	return err;
 }
 
@@ -1072,6 +1122,8 @@ static int ntfs_stream_finish_remove(struct inode *attr_vi)
 	}
 	err = ntfs_attr_rm(attr_ni);
 	if (!err) {
+		/* Unlink holds the stream lock, so use the MFT record lock. */
+		generic_update_time(VFS_I(ni), FS_UPD_CMTIME, 0);
 		NInoClearDirty(attr_ni);
 		remove_inode_hash(attr_vi);
 	} else {
@@ -1109,7 +1161,6 @@ int ntfs_stream_put(struct inode *vi)
  * @uname: UTF-16LE stream name
  * @uname_len: length of @uname in UTF-16 code units
  * @expected_vi: expected cached stream inode, or NULL
- * @locked_dir: parent directory locked by the VFS, or NULL
  *
  * Refuse removal while the stream is open. If @expected_vi is non-NULL, it
  * must be the inode currently associated with the named attribute.
@@ -1118,8 +1169,7 @@ int ntfs_stream_put(struct inode *vi)
  * errno.
  */
 int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
-		u32 uname_len, struct inode *expected_vi,
-		struct inode *locked_dir)
+		u32 uname_len, struct inode *expected_vi)
 {
 	struct inode *attr_vi;
 	struct ntfs_inode *attr_ni;
@@ -1172,8 +1222,6 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 	mutex_unlock(&ni->mrec_lock);
 
 	err = ntfs_stream_finish_remove(attr_vi);
-	if (!err)
-		ntfs_update_base_time_for_dir(ni, locked_dir);
 	iput(attr_vi);
 	return err;
 
@@ -1483,8 +1531,7 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
 		err = mnt_want_write_file(filp);
 		if (err)
 			goto out_free;
-		err = ntfs_remove_named_stream(base_ni, sname,
-					       sname_len, NULL, NULL);
+		err = ntfs_remove_named_stream(base_ni, sname, sname_len, NULL);
 		mnt_drop_write_file(filp);
 		goto out_free;
 	}
@@ -1532,7 +1579,7 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
 		if (!err)
 			file_accessed(filp);
 	} else {
-		inode_lock(stream_vi);
+		ntfs_stream_lock_pair(stream_vi);
 		inode_dio_wait(stream_vi);
 		/* Exclude faults before taking MFT record and folio locks. */
 		filemap_invalidate_lock(stream_vi->i_mapping);
@@ -1549,6 +1596,7 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
 				req->bytes_returned = ret;
 		}
 		filemap_invalidate_unlock(stream_vi->i_mapping);
+		ntfs_stream_unlock_base(stream_vi);
 		inode_unlock(stream_vi);
 	}
 	if (claimed) {
diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index 8d9dc955999e..3a6d316e45aa 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -488,12 +488,13 @@ static struct ntfs_inode *__ntfs_create(const struct mnt_idmap *idmap, struct in
 
 	inode_inc_iversion(vi);
 
-	simple_inode_init_ts(vi);
-	ni->i_crtime = inode_get_ctime(vi);
-
+	if (name)
+		mutex_lock(&dir_ni->mrec_lock);
+	ni->i_crtime = simple_inode_init_ts(vi);
 	if (name) {
 		inode_set_mtime_to_ts(dir, ni->i_crtime);
 		inode_set_ctime_to_ts(dir, ni->i_crtime);
+		mutex_unlock(&dir_ni->mrec_lock);
 		mark_inode_dirty(dir);
 	}
 
@@ -1206,7 +1207,14 @@ static int ntfs_delete(struct ntfs_inode *ni, struct ntfs_inode *dir_ni,
 	}
 
 	ntfs_attr_put_search_ctx(actx);
-	if (need_lock == true) {
+	if (need_lock) {
+		if (!S_ISDIR(VFS_I(ni)->i_mode)) {
+			struct inode *dir = VFS_I(dir_ni);
+			struct timespec64 now = inode_set_ctime_current(dir);
+
+			inode_set_mtime_to_ts(dir, now);
+			inode_set_ctime_to_ts(VFS_I(ni), now);
+		}
 		mutex_unlock(&dir_ni->mrec_lock);
 		mutex_unlock(&ni->mrec_lock);
 		if (link_count_zero)
@@ -1263,9 +1271,7 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 	if (err)
 		goto out;
 
-	inode_set_mtime_to_ts(dir, inode_set_ctime_current(dir));
 	mark_inode_dirty(dir);
-	inode_set_ctime_to_ts(vi, inode_get_ctime(dir));
 	if (vi->i_nlink)
 		mark_inode_dirty(vi);
 out:
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 6d741102b524..7ce32079b450 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -41,13 +41,14 @@ void ntfs_set_default_dentry_ops(struct super_block *sb);
 
 void ntfs_stream_inode_refresh(struct inode *inode);
 int ntfs_stream_inode_validate(struct inode *inode);
+void ntfs_stream_lock_pair(struct inode *inode);
+void ntfs_stream_unlock_base(struct inode *inode);
 void ntfs_stream_update_base_time(struct ntfs_inode *base_ni);
 bool ntfs_stream_unlinked(struct ntfs_inode *base_ni,
 		const __le16 *name, u32 name_len);
 int ntfs_stream_put(struct inode *inode);
 int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *name,
-		u32 name_len, struct inode *expected_inode,
-		struct inode *locked_dir);
+		u32 name_len, struct inode *expected_inode);
 
 int ntfs_stream_validate_for_mutation(struct inode *inode, bool nowait);
 long ntfs_ioctl_stream_read(struct file *file, unsigned long arg);
@@ -66,6 +67,7 @@ int ntfs_file_open(struct inode *inode, struct file *file);
 int ntfs_file_release(struct inode *inode, struct file *file);
 int ntfs_file_fsync(struct file *file, loff_t start, loff_t end,
 		int datasync);
+int ntfs_check_stream_size(struct inode *vi, loff_t size);
 int ntfs_setattr_size(struct inode *inode, struct iattr *attr);
 void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to);
 loff_t ntfs_file_llseek(struct file *file, loff_t offset, int whence);
-- 
2.25.1

