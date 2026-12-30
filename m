Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634714;
	b=2ce8Qrq9G9GyiEjLZ1ldOR/MhkvoAoYSz4w0/HLYAt7xavVuz/ZdoaMwCLDxQ35eJPh4
	 lZvKqjmVnBPprPEVCIIBoPFi8irpXqiWF5xE5ta4o2k64vGscyDDgluBGD35FIRWX9F6Q
	 iht5JJboJblX00bnHM6BpQilQ0+YCnZrBYfxpCHuLi0F3ogxZGuKY1s/GP11akCBv4Nt/
	 kguE3NH5nVjrzb+eaEavxumfvfHs52/OKINaEN8PP/3NJG9/yIjRg5jr9bL3VV0ZiBIXw
	 OxmsYCS4bEJyFYSMti7m3DDKiStlKRD2cCYqmvWQNCWcm2/Ak7cKKmKwasg/mNcW44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSKz+EA8mncTTCaGho0KIjVVc6mcmnIgG/V73QxnPvw=;
	b=YXNxGgNKwHB+AapdpnJ2SrjElxgq/z1qrInXGrJxCkeuqIAi6WyHaR9o/OkqWuet5z0y
	 eBgJUNIUEj0a+ryMXfIE2pt1fTyuWiY1Tpw8bue02i5ktmPxF5FWTWrW2Ky96QeMOzaxN
	 yOuUY/2cR98eYCkdCeHnCcbiCwI3l0yk9amiXbIAmBjSIuQYfbv5So1yvwlNPf4PwjV1z
	 RLRCs70gJx+kyueBhA1wzM7aUT4QbT4sMUn8rhBroa3vnRV7SbxT4JE8wZmhN4kPnTGN+
	 pxAiKnDtoVqTVHAhsf9QGgyZCnewX5ekd/EKr4CTJjU8ZlqBpk2MrgytPca0YNoA+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaUzQY40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2593606A683
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 12:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PaUzQY40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39A161F000D9;
	Wed, 30 Dec 2026 12:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634713;
	bh=qSKz+EA8mncTTCaGho0KIjVVc6mcmnIgG/V73QxnPvw=;
	h=From:To:Cc:Subject:Date;
	b=PaUzQY40FpyE0mnTXlf5WfY9NJtOi61vpb3XfsRcyIAM/MQS+F/24ebQJ5vMWqN46
	 OEah+oH46amofHznIYOQTCMb26qlLgNOrhcGTBFut+Wf1jz3XMyVchXpzb+V8FXq3P
	 gcJ8s9Vivt/Xjd9PldN8v5wEqWS9zlBI4iGll6IszC9ABtT9I63OOoSXnzuW3ZZevq
	 qPJcciQQRapIbWoCA2PF5f+++CG5VFl5HNF0GvK7lEGCrAZc8k9Z/YXm99nqInqwSf
	 z4sV6cIE3JasZ3SVqj5mBzUXOBIxrTVlOMkE7I9Oj2n25gGXR2EnHyJ02nD13HdnDL
	 j3gbmaPsDhP8A==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	stable@kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v2] ntfs: lock named streams and base inodes in rename order
Date: Wed, 30 Dec 2026 21:44:55 +0900
Message-Id: <20261230124455.50054-1-linkinjeon@kernel.org>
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

With streams_interface=windows, ftruncate() and NTFS_IOC_STREAM_WRITE
can take the base inode's i_rwsem while holding the stream's i_rwsem.
If the base inode has the lower address, vfs_rename() locks it first
and waits for the stream. Both tasks can block before ntfs_rename()
can return -EOPNOTSUPP.

Follow VFS rename order when both locks are needed. Lock regular files
by inode address and directories before their streams. The VFS calls
->setattr() with the stream locked. If the base comes first and
inode_trylock() fails, drop the stream lock and take both in order.
Claim the stream afterwards so unlink can finish while setattr waits.

Check permissions and set-ID bits on the locked base. Validate the
stream size before changing base metadata and release the base lock
before truncating the stream. Limit posix_acl_chmod() to mode changes
so truncating directory streams cannot clear SGID on directories with
extended access ACLs.

Take both locks up front only for blocking appends so the offset stays
valid through privilege removal. For stream fallocate, remove privileges
before reading i_size or taking invalidate_lock since ->setattr() can
drop the stream lock. As with write, this can clear set-ID bits even
if allocation later fails.

Update base timestamps under the MFT record lock so stream writes and
unlink never have to take the base i_rwsem for timestamp updates.
Sample implicit times under the same lock to avoid overwriting newer
timestamps.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Cc: stable@kernel.org
Reported-by: Wahid Khan <wahidzk0091@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v2:
- Take both locks up front only for blocking stream appends.
- Release the base lock before truncation and keep it out of stream
  allocation, writeback and ioctl data writes.
- Recheck set-ID bits on the locked base during privilege removal.

 fs/ntfs/ea.c           |  30 +++---
 fs/ntfs/file.c         | 109 +++++++++++++++-----
 fs/ntfs/inode.c        |   8 +-
 fs/ntfs/inode.h        |   3 +
 fs/ntfs/named_stream.c | 225 +++++++++++++++++++++++++----------------
 fs/ntfs/namei.c        |  18 ++--
 fs/ntfs/stream.h       |   6 +-
 7 files changed, 258 insertions(+), 141 deletions(-)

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
index ab3cf142a005..6a09d040f7a8 100644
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
 
+	/* Stream I/O may have advanced the times since notify_change(). */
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
+	bool base_lock_held = false;
 	ssize_t ret;
 	ssize_t count;
 	loff_t pos, end;
@@ -1121,8 +1137,14 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock(vi))
 			return -EAGAIN;
-	} else
+	} else if ((iocb->ki_flags & IOCB_APPEND) &&
+		   ntfs_inode_is_named_stream(ni)) {
+		/* Keep the append offset stable through privilege removal. */
+		ntfs_stream_lock_pair(vi);
+		base_lock_held = true;
+	} else {
 		inode_lock(vi);
+	}
 
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
@@ -1144,6 +1166,10 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	err = ntfs_file_modified(iocb);
+	if (base_lock_held) {
+		ntfs_stream_unlock_base(vi);
+		base_lock_held = false;
+	}
 	if (err) {
 		ret = err;
 		goto out_lock;
@@ -1218,6 +1244,8 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ntfs_write_rollback(iocb, ret, pos, end, old_init_size,
 				    old_data_size, old_alloc_size);
 out_lock:
+	if (base_lock_held)
+		ntfs_stream_unlock_base(vi);
 	inode_unlock(vi);
 	if (ret > 0)
 		ret = generic_write_sync(iocb, ret);
@@ -1752,15 +1780,21 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 
 	inode_lock(vi);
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
+
+		/*
+		 * ->setattr() may drop the stream lock to follow rename order.
+		 * Do this before sampling i_size or taking invalidate_lock.
+		 */
+		err = file_remove_privs(file);
+		if (err)
+			goto out_unlock;
 	}
 	old_size = i_size_read(vi);
 
@@ -1789,7 +1823,7 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	err = file_modified(file);
+	err = stream ? file_update_time(file) : file_modified(file);
 out:
 	if (!err && mode == 0 && NInoNonResident(ni)) {
 		new_size = i_size_read(vi);
@@ -1804,11 +1838,14 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 			ntfs_stream_update_base_time(base_ni);
 		} else {
 			NInoSetFileNameDirty(ni);
+			mutex_lock(&ni->mrec_lock);
 			inode_set_mtime_to_ts(vi, inode_set_ctime_current(vi));
+			mutex_unlock(&ni->mrec_lock);
 			mark_inode_dirty(vi);
 		}
 	}
 
+out_unlock:
 	inode_unlock(vi);
 	return err;
 }
@@ -1831,7 +1868,29 @@ const struct file_operations ntfs_file_ops = {
 	.setlease	= generic_setlease,
 };
 
+/* Stream I/O can update the base timestamps without i_rwsem. */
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
index 33b23d66a99b..e3342009cfed 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -536,6 +536,7 @@ void __ntfs_init_inode(struct super_block *sb, struct ntfs_inode *ni)
 	rwlock_init(&ni->size_lock);
 	ni->initialized_size = ni->allocated_size = 0;
 	ni->seq_no = 0;
+	ni->stream_base_lock_held = false;
 	atomic_set(&ni->count, 1);
 	ni->vol = NTFS_SB(sb);
 	atomic_set(&ni->stream_open_count, 0);
@@ -2714,18 +2715,19 @@ int ntfs_truncate_vfs(struct inode *vi, loff_t new_size, loff_t i_size)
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
 
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846..a7c8ec6d6fed 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -30,6 +30,8 @@ enum ntfs_inode_mutex_lock_class {
  * @flags: Flags describing the file. (Copy from STANDARD_INFORMATION).
  * @mft_no: Number of the mft record / inode.
  * @seq_no: Sequence number of the mft record.
+ * @stream_base_lock_held: Both inode locks held on entry to ->setattr().
+ *   Protected by the stream inode's i_rwsem.
  * @count: Inode reference count for book keeping.
  * @vol: Pointer to the ntfs volume of this inode.
  *
@@ -103,6 +105,7 @@ struct ntfs_inode {
 	__le32 flags;
 	u64 mft_no;
 	u16 seq_no;
+	bool stream_base_lock_held;
 	atomic_t count;
 	struct ntfs_volume *vol;
 	__le32 type;
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index e3e745556ce7..05b22bcab55d 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -71,6 +71,7 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	if (!ntfs_inode_is_named_stream(ni) || ni->nr_extents != -1)
 		return;
 
+	lockdep_assert_held(&ni->ext.base_ntfs_ino->mrec_lock);
 	base_vi = VFS_I(ni->ext.base_ntfs_ino);
 	vi->i_uid = base_vi->i_uid;
 	vi->i_gid = base_vi->i_gid;
@@ -82,49 +83,49 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	vi->i_generation = base_vi->i_generation;
 }
 
-/* Caller must hold the base inode's i_rwsem. */
-static void ntfs_stream_set_base_time(struct inode *base_vi)
+/*
+ * Follow VFS rename ordering. Directory streams are regular files, so
+ * their base directory always comes first. Append holds both locks
+ * across ->setattr() so the stream size cannot change.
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
+	ni->stream_base_lock_held = true;
 }
 
-/*
- * ntfs_stream_update_base_time() - Update base timestamps after a stream change
- * @base_ni: base inode containing the stream attribute
- *
- * Update the base inode's mtime and ctime and mark it dirty. The helper takes
- * the base inode lock.
- */
-void ntfs_stream_update_base_time(struct ntfs_inode *base_ni)
+void ntfs_stream_unlock_base(struct inode *inode)
 {
-	struct inode *base_vi = VFS_I(base_ni);
+	struct ntfs_inode *ni = NTFS_I(inode);
 
-	inode_lock_nested(base_vi, I_MUTEX_PARENT);
-	ntfs_stream_set_base_time(base_vi);
-	inode_unlock(base_vi);
+	lockdep_assert_held_write(&inode->i_rwsem);
+	ni->stream_base_lock_held = false;
+	inode_unlock(VFS_I(ni->ext.base_ntfs_ino));
 }
 
 /*
- * ntfs_update_base_time_for_dir() - Update base timestamps from
- * a directory operation
+ * ntfs_stream_update_base_time() - Update timestamps on the stream's base inode
  * @base_ni: base inode containing the stream attribute
- * @locked_dir: parent directory locked by the VFS, or NULL
  *
- * The VFS already holds @locked_dir's i_rwsem for create and unlink. Avoid
- * recursively acquiring it when the base inode is that directory itself.
+ * Taking the base i_rwsem while holding the stream lock can deadlock
+ * with rename. Serialize timestamp updates on the shared MFT record.
  */
-static void ntfs_update_base_time_for_dir(struct ntfs_inode *base_ni,
-					  struct inode *locked_dir)
+void ntfs_stream_update_base_time(struct ntfs_inode *base_ni)
 {
 	struct inode *base_vi = VFS_I(base_ni);
 
-	if (base_vi != locked_dir) {
-		ntfs_stream_update_base_time(base_ni);
-		return;
-	}
-
-	ntfs_stream_set_base_time(base_vi);
+	mutex_lock(&base_ni->mrec_lock);
+	inode_set_mtime_to_ts(base_vi, inode_set_ctime_current(base_vi));
+	mutex_unlock(&base_ni->mrec_lock);
+	mark_inode_dirty(base_vi);
 }
 
 /*
@@ -686,7 +687,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 		}
 		mutex_unlock(&base_ni->mrec_lock);
 		if (stream_created)
-			ntfs_update_base_time_for_dir(base_ni, dir);
+			ntfs_stream_update_base_time(base_ni);
 		if (!IS_ERR(stream_vi))
 			iput(stream_vi);
 		if (rollback_vi)
@@ -696,7 +697,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 	}
 	mutex_unlock(&base_ni->mrec_lock);
 	if (stream_created)
-		ntfs_update_base_time_for_dir(base_ni, dir);
+		ntfs_stream_update_base_time(base_ni);
 	iput(base_vi);
 	return stream_vi;
 
@@ -753,7 +754,7 @@ int ntfs_unlink_named_stream(struct inode *dir, struct dentry *dentry)
 	 * file write access. The shared helper enforces NTFS delete restrictions.
 	 */
 	err = ntfs_remove_named_stream(NTFS_I(base_vi), stream_name,
-			stream_len, dentry->d_inode, dir);
+			stream_len, dentry->d_inode);
 
 out_iput:
 	iput(base_vi);
@@ -880,74 +881,114 @@ static int ntfs_stream_getattr(const struct mnt_idmap *idmap,
 }
 
 /*
- * Apply size changes to the stream and route shared inode metadata changes to
- * its base inode.
+ * VFS enters ->setattr with the stream locked. If the base comes first
+ * and is busy, the dentry pins the stream and the stream pins its base
+ * while we drop the stream lock. The base inode is authoritative for
+ * permissions, which are checked under its lock after this returns.
  */
-static int ntfs_stream_setattr_common(const struct mnt_idmap *idmap,
-		struct inode *inode, struct iattr *attr)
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
+	bool kill_privs = (valid & ATTR_FORCE) &&
+			  (valid & (ATTR_KILL_SUID | ATTR_KILL_SGID | ATTR_KILL_PRIV));
+
+	if (valid & (ATTR_KILL_SUID | ATTR_KILL_SGID))
+		valid &= ~ATTR_MODE;
+
+	/* Directory SGID controls group inheritance for new children. */
+	if (S_ISDIR(base_vi->i_mode))
+		return valid & ~(ATTR_KILL_SUID | ATTR_KILL_SGID);
+
+	/* The base mode may have changed while we waited for its lock. */
+	if (((valid & ATTR_SIZE) || kill_privs) &&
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
+/* Check the stream size and apply shared metadata to the locked base. */
+static int ntfs_stream_setattr_base(const struct mnt_idmap *idmap,
+				    struct inode *inode, struct iattr *attr)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
-	struct inode *base_vi = VFS_I(ni->ext.base_ntfs_ino);
-	struct dentry *base_dentry = NULL;
+	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
+	struct inode *base_vi = VFS_I(base_ni);
 	struct iattr base_attr = *attr;
 	int err;
 
+	lockdep_assert_held_write(&base_vi->i_rwsem);
+	base_attr.ia_valid = ntfs_stream_setattr_flags(idmap, base_vi,
+						       attr->ia_valid);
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
 
-	if (attr->ia_valid & ATTR_SIZE)
-		err = ntfs_setattr_size(inode, attr);
-	else
-		err = 0;
-out:
-	dput(base_dentry);
-	return err;
+	return 0;
 }
 
 /* Hold the stream against unlink while applying VFS setattr operations. */
@@ -956,6 +997,7 @@ static int ntfs_stream_setattr(const struct mnt_idmap *idmap,
 {
 	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(inode);
+	bool base_lock_held = ni->stream_base_lock_held;
 	bool claimed = false;
 	int err;
 
@@ -963,14 +1005,24 @@ static int ntfs_stream_setattr(const struct mnt_idmap *idmap,
 	if (err)
 		return err;
 
-	if (!(attr->ia_valid & ATTR_FILE)) {
+	if (!base_lock_held)
+		ntfs_stream_lock_for_setattr(inode);
+
+	/* Let unlink finish while we wait. Open files already hold the stream. */
+	if (attr->ia_valid & ATTR_FILE) {
+		err = ntfs_stream_validate_for_mutation(inode, false);
+	} else {
 		err = ntfs_stream_claim(inode);
-		if (err)
-			return err;
-		claimed = true;
+		claimed = !err;
 	}
 
-	err = ntfs_stream_setattr_common(idmap, inode, attr);
+	if (!err)
+		err = ntfs_stream_setattr_base(idmap, inode, attr);
+	if (!base_lock_held)
+		ntfs_stream_unlock_base(inode);
+
+	if (!err && (attr->ia_valid & ATTR_SIZE))
+		err = ntfs_setattr_size(inode, attr);
 	if (claimed)
 		ntfs_stream_put(inode);
 	return err;
@@ -1072,6 +1124,8 @@ static int ntfs_stream_finish_remove(struct inode *attr_vi)
 	}
 	err = ntfs_attr_rm(attr_ni);
 	if (!err) {
+		/* Unlink holds the stream lock, so use the MFT record lock. */
+		generic_update_time(VFS_I(ni), FS_UPD_CMTIME, 0);
 		NInoClearDirty(attr_ni);
 		remove_inode_hash(attr_vi);
 	} else {
@@ -1109,7 +1163,6 @@ int ntfs_stream_put(struct inode *vi)
  * @uname: UTF-16LE stream name
  * @uname_len: length of @uname in UTF-16 code units
  * @expected_vi: expected cached stream inode, or NULL
- * @locked_dir: parent directory locked by the VFS, or NULL
  *
  * Refuse removal while the stream is open. If @expected_vi is non-NULL, it
  * must be the inode currently associated with the named attribute.
@@ -1118,8 +1171,7 @@ int ntfs_stream_put(struct inode *vi)
  * errno.
  */
 int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
-		u32 uname_len, struct inode *expected_vi,
-		struct inode *locked_dir)
+		u32 uname_len, struct inode *expected_vi)
 {
 	struct inode *attr_vi;
 	struct ntfs_inode *attr_ni;
@@ -1172,8 +1224,6 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 	mutex_unlock(&ni->mrec_lock);
 
 	err = ntfs_stream_finish_remove(attr_vi);
-	if (!err)
-		ntfs_update_base_time_for_dir(ni, locked_dir);
 	iput(attr_vi);
 	return err;
 
@@ -1483,8 +1533,7 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
 		err = mnt_want_write_file(filp);
 		if (err)
 			goto out_free;
-		err = ntfs_remove_named_stream(base_ni, sname,
-					       sname_len, NULL, NULL);
+		err = ntfs_remove_named_stream(base_ni, sname, sname_len, NULL);
 		mnt_drop_write_file(filp);
 		goto out_free;
 	}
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

