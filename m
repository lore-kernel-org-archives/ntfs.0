Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694112;
	b=NTGxoDwzEEammOmTJDTxGiwADqNlgovAEZRQHTucPqJ0FcetbS1CaDMT/b59y8QAVzSz
	 qwlnjQVUsqsHnaZOaKeCiwVRMLrsSq5gtUaKYBoClx8Q1aPo/JghK0FX40Ry3iqV6APP0
	 3hR3BeP1xT8kW4oQs1U6ZMdewXQgncNtXHOtAE6hujnBDLD3XZeTcF41SoErPMqXajsVK
	 YcizFNDheYrY2PqRRPsmjrVocf/K43qn3RJ0ia4q0i4DVXZHTHLI9KrFCwwM9xyRUQK++
	 UHHUJUS6mscHMsyKhyyb17VlkyDYCJYpyijXh5fDl4Lqvg1gKCryFIwuKkHNP1Y7oBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bc/t167FXIaTvG3JxSTcGs1OxH9SrT36kIbZUbnVGLs=;
	b=sa2Lx2aRxdiVaRdLhJdUDxmH9NqICeeUAUpVIiRX6zRlfh2RVBrK7L0PHofZQz8X8DoN
	 sUjHe0YoPBCxg2td4PsHv9BiZC9mW1Hy43iNbcO5rHA4C04Sub3B4a8o/goYV5hjvVoKO
	 K2G8USmFSp2fhZkHXeiduHZPMgx30vfcTGjaVtYst96u2P8zmngJTOYtE4y2gjMgEXPZP
	 k1KcXEg1/8smubtte/8WyHKPgcT9ahuLfN4FtMg3faeAkocov6dmE/QDruLPorT+OU4Rj
	 DxmaYZSkWjTiR2lCsqkTiyJPmpulkQaF9IthoBqUknJVZYg0SoZghP3wTPWxVGsaGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osAhczCB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6AC606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 05:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osAhczCB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39C51F000DA;
	Thu, 31 Dec 2026 05:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798694112;
	bh=Bc/t167FXIaTvG3JxSTcGs1OxH9SrT36kIbZUbnVGLs=;
	h=From:To:Cc:Subject:Date;
	b=osAhczCBadiGPVcwp3cVDMDE2lwxWyOwnhI17qv7W+h16NZshXaNtKFI2LkMY41eo
	 4NyacIIXWIsEhC9pMWAFzFkj/hmSr1YL5npl2I4nX3em4S/bTJMTU87b8zn5MZK+D6
	 4rb9GjmdLjvWCvMOjQOwwJJBlA1NNtUNbgixM/YTJdmeFBeV4itgUbJUitAKYW9rIz
	 wQvvenmw3XHcmtY1XgUXFUAXqGUJFGlDDLScJo5erWoGFV/NhRiSP5725wFYWLiI9Z
	 rzcnNC2lixsU1K0RHw77/jsX1CUH2W6lH6ODHb0VRdt0+QK7xBoIxCcTl/ESXVqlcz
	 S7j/M88yGC+KQ==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v3] ntfs: lock named streams and base inodes in rename order
Date: Thu, 31 Dec 2026 14:14:53 +0900
Message-Id: <20261231051454.11828-1-linkinjeon@kernel.org>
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

With streams_interface=windows, stream ftruncate() and ioctl writes
can take the stream i_rwsem before the base i_rwsem. vfs_rename()
can take them in reverse order and deadlock.

Take both inode locks in VFS rename order. If VFS holds the stream
lock and the base inode comes first, try the base lock and reacquire
both in order on contention. Validate or claim the stream after
reacquiring the locks. If EOF changes during privilege removal, retry
write checks with the original length before changing metadata.

Check permissions and set-ID bits on the locked base, then release
its i_rwsem before stream I/O or truncation. Remove privileges before
fallocate reads stream size. Serialize base timestamp updates,
including rmdir(), under mrec_lock. Mask directory set-ID bits on
stream inodes and limit posix_acl_chmod() to mode changes.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Reported-by: Wahid Khan <wahidzk0091@gmail.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v3:
- Keep base inode locking in named_stream.c. Drop the extra lock
  state from struct ntfs_inode and the append path.
- Retry privilege removal if EOF changes while the stream lock is
  dropped. Recheck the append offset and write length first.
- Mask directory set-ID bits on streams so the VFS does not try to
  clear them on every write.
- Update directory atime and mtime under mrec_lock in ntfs_delete().

v2:
- Take both locks up front only for blocking stream appends.
- Release the base lock before truncation and keep it out of stream
  allocation, writeback and ioctl data writes.
- Recheck set-ID bits on the locked base during privilege removal.

 fs/ntfs/ea.c           |  30 +++---
 fs/ntfs/file.c         | 110 +++++++++++++++-----
 fs/ntfs/inode.c        |  14 +--
 fs/ntfs/named_stream.c | 230 ++++++++++++++++++++++++-----------------
 fs/ntfs/namei.c        |  30 ++++--
 fs/ntfs/stream.h       |  12 ++-
 6 files changed, 269 insertions(+), 157 deletions(-)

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
index ab3cf142a005..159ae9e483b4 100644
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
@@ -1096,6 +1111,9 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct inode *vi = file->f_mapping->host;
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_volume *vol = ni->vol;
+	bool stream = ntfs_inode_is_named_stream(ni);
+	size_t orig_count = iov_iter_count(from);
+	loff_t stream_size = 0;
 	ssize_t ret;
 	ssize_t count;
 	loff_t pos, end;
@@ -1124,6 +1142,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	} else
 		inode_lock(vi);
 
+retry:
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
 		goto out_lock;
@@ -1143,7 +1162,18 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		goto out_lock;
 	}
 
+	/*
+	 * If privilege removal dropped the stream lock and EOF moved,
+	 * recheck the append offset and limits with the original length.
+	 */
+	if (stream)
+		stream_size = i_size_read(vi);
 	err = ntfs_file_modified(iocb);
+	if (err == -EAGAIN && stream && !(iocb->ki_flags & IOCB_NOWAIT) &&
+	    stream_size != i_size_read(vi)) {
+		iov_iter_reexpand(from, orig_count);
+		goto retry;
+	}
 	if (err) {
 		ret = err;
 		goto out_lock;
@@ -1752,15 +1782,20 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 
 	inode_lock(vi);
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
-		inode_unlock(vi);
-		return -EOPNOTSUPP;
+		err = -EOPNOTSUPP;
+		goto out_unlock;
 	}
 	if (stream) {
-		err = ntfs_stream_validate_for_mutation(vi, false);
-		if (err) {
-			inode_unlock(vi);
-			return err;
-		}
+		/* Finish privilege removal before taking invalidate_lock. */
+		do {
+			err = ntfs_stream_validate_for_mutation(vi, false);
+			if (err)
+				goto out_unlock;
+			old_size = i_size_read(vi);
+			err = file_remove_privs(file);
+		} while (err == -EAGAIN && old_size != i_size_read(vi));
+		if (err)
+			goto out_unlock;
 	}
 	old_size = i_size_read(vi);
 
@@ -1789,7 +1824,7 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	err = file_modified(file);
+	err = stream ? file_update_time(file) : file_modified(file);
 out:
 	if (!err && mode == 0 && NInoNonResident(ni)) {
 		new_size = i_size_read(vi);
@@ -1804,11 +1839,14 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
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
@@ -1831,7 +1869,29 @@ const struct file_operations ntfs_file_ops = {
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
index 33b23d66a99b..41f4027a9e74 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1443,10 +1443,11 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
 	vi->i_generation = ni->seq_no = base_ni->seq_no;
 
 	/* Named data streams are regular files throughout initialization. */
-	vi->i_mode = base_vi->i_mode & ~S_IFMT;
-	if (ni->type == AT_DATA && ni->name_len) {
-		vi->i_mode |= S_IFREG;
+	if (ntfs_inode_is_named_stream(ni)) {
+		vi->i_mode = ntfs_stream_mode(base_vi->i_mode);
 		vi->i_flags = base_vi->i_flags;
+	} else {
+		vi->i_mode = base_vi->i_mode & ~S_IFMT;
 	}
 
 	m = map_mft_record(base_ni);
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
 
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index e3e745556ce7..7599f9e5475a 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -71,10 +71,11 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	if (!ntfs_inode_is_named_stream(ni) || ni->nr_extents != -1)
 		return;
 
+	lockdep_assert_held(&ni->ext.base_ntfs_ino->mrec_lock);
 	base_vi = VFS_I(ni->ext.base_ntfs_ino);
 	vi->i_uid = base_vi->i_uid;
 	vi->i_gid = base_vi->i_gid;
-	vi->i_mode = (base_vi->i_mode & ~S_IFMT) | S_IFREG;
+	vi->i_mode = ntfs_stream_mode(base_vi->i_mode);
 	vi->i_flags = base_vi->i_flags;
 	inode_set_mtime_to_ts(vi, inode_get_mtime(base_vi));
 	inode_set_ctime_to_ts(vi, inode_get_ctime(base_vi));
@@ -82,49 +83,21 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	vi->i_generation = base_vi->i_generation;
 }
 
-/* Caller must hold the base inode's i_rwsem. */
-static void ntfs_stream_set_base_time(struct inode *base_vi)
-{
-	inode_set_mtime_to_ts(base_vi, inode_set_ctime_current(base_vi));
-	mark_inode_dirty(base_vi);
-}
-
 /*
- * ntfs_stream_update_base_time() - Update base timestamps after a stream change
+ * ntfs_stream_update_base_time() - Update timestamps on the stream's base inode
  * @base_ni: base inode containing the stream attribute
  *
- * Update the base inode's mtime and ctime and mark it dirty. The helper takes
- * the base inode lock.
+ * Taking the base i_rwsem while holding the stream lock can deadlock
+ * with rename. Serialize timestamp updates on the shared MFT record.
  */
 void ntfs_stream_update_base_time(struct ntfs_inode *base_ni)
 {
 	struct inode *base_vi = VFS_I(base_ni);
 
-	inode_lock_nested(base_vi, I_MUTEX_PARENT);
-	ntfs_stream_set_base_time(base_vi);
-	inode_unlock(base_vi);
-}
-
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
+	mutex_lock(&base_ni->mrec_lock);
+	inode_set_mtime_to_ts(base_vi, inode_set_ctime_current(base_vi));
+	mutex_unlock(&base_ni->mrec_lock);
+	mark_inode_dirty(base_vi);
 }
 
 /*
@@ -686,7 +659,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 		}
 		mutex_unlock(&base_ni->mrec_lock);
 		if (stream_created)
-			ntfs_update_base_time_for_dir(base_ni, dir);
+			ntfs_stream_update_base_time(base_ni);
 		if (!IS_ERR(stream_vi))
 			iput(stream_vi);
 		if (rollback_vi)
@@ -696,7 +669,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 	}
 	mutex_unlock(&base_ni->mrec_lock);
 	if (stream_created)
-		ntfs_update_base_time_for_dir(base_ni, dir);
+		ntfs_stream_update_base_time(base_ni);
 	iput(base_vi);
 	return stream_vi;
 
@@ -753,7 +726,7 @@ int ntfs_unlink_named_stream(struct inode *dir, struct dentry *dentry)
 	 * file write access. The shared helper enforces NTFS delete restrictions.
 	 */
 	err = ntfs_remove_named_stream(NTFS_I(base_vi), stream_name,
-			stream_len, dentry->d_inode, dir);
+			stream_len, dentry->d_inode);
 
 out_iput:
 	iput(base_vi);
@@ -863,7 +836,7 @@ static int ntfs_stream_getattr(const struct mnt_idmap *idmap,
 		stat->attributes |= STATX_ATTR_APPEND;
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 			STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
-	stat->mode = (stat->mode & ~S_IFMT) | S_IFREG;
+	stat->mode = ntfs_stream_mode(stat->mode);
 
 	if (request_mask & STATX_DIOALIGN) {
 		unsigned int align =
@@ -880,74 +853,127 @@ static int ntfs_stream_getattr(const struct mnt_idmap *idmap,
 }
 
 /*
- * Apply size changes to the stream and route shared inode metadata changes to
- * its base inode.
+ * VFS enters ->setattr with the stream locked. If the base comes first
+ * and is busy, the dentry pins the stream and the stream pins its base
+ * while we drop the stream lock. The base inode is authoritative for
+ * permissions, which are checked under its lock after this returns.
+ * Return true if EOF moved while the stream was unlocked.
  */
-static int ntfs_stream_setattr_common(const struct mnt_idmap *idmap,
-		struct inode *inode, struct iattr *attr)
+static bool ntfs_stream_lock_for_setattr(struct inode *inode,
+					 struct inode *base_vi)
+{
+	bool dir = S_ISDIR(base_vi->i_mode);
+	loff_t size;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (!dir && inode < base_vi) {
+		inode_lock_nested(base_vi, I_MUTEX_NONDIR2);
+		return false;
+	}
+	if (inode_trylock(base_vi))
+		return false;
+
+	size = i_size_read(inode);
+	inode_unlock(inode);
+	if (dir) {
+		inode_lock_nested(base_vi, I_MUTEX_CHILD);
+		inode_lock(inode);
+	} else {
+		lock_two_nondirectories(inode, base_vi);
+	}
+	return size != i_size_read(inode);
+}
+
+static bool ntfs_stream_kill_privs(unsigned int valid)
+{
+	return (valid & ATTR_FORCE) &&
+	       (valid & (ATTR_KILL_SUID | ATTR_KILL_SGID | ATTR_KILL_PRIV));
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
+	/* The base mode may have changed while we waited for its lock. */
+	if (((valid & ATTR_SIZE) || ntfs_stream_kill_privs(valid)) &&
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
@@ -956,6 +982,8 @@ static int ntfs_stream_setattr(const struct mnt_idmap *idmap,
 {
 	struct inode *inode = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(inode);
+	struct inode *base_vi = VFS_I(ni->ext.base_ntfs_ino);
+	unsigned int valid = attr->ia_valid;
 	bool claimed = false;
 	int err;
 
@@ -963,14 +991,27 @@ static int ntfs_stream_setattr(const struct mnt_idmap *idmap,
 	if (err)
 		return err;
 
-	if (!(attr->ia_valid & ATTR_FILE)) {
+	/* Recheck write limits before removing privileges at the new EOF. */
+	if (ntfs_stream_lock_for_setattr(inode, base_vi) &&
+	    !(valid & ATTR_SIZE) && ntfs_stream_kill_privs(valid)) {
+		inode_unlock(base_vi);
+		return -EAGAIN;
+	}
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
+	inode_unlock(base_vi);
+
+	if (!err && (attr->ia_valid & ATTR_SIZE))
+		err = ntfs_setattr_size(inode, attr);
 	if (claimed)
 		ntfs_stream_put(inode);
 	return err;
@@ -1072,6 +1113,8 @@ static int ntfs_stream_finish_remove(struct inode *attr_vi)
 	}
 	err = ntfs_attr_rm(attr_ni);
 	if (!err) {
+		/* Unlink holds the stream lock, so use the MFT record lock. */
+		generic_update_time(VFS_I(ni), FS_UPD_CMTIME, 0);
 		NInoClearDirty(attr_ni);
 		remove_inode_hash(attr_vi);
 	} else {
@@ -1109,7 +1152,6 @@ int ntfs_stream_put(struct inode *vi)
  * @uname: UTF-16LE stream name
  * @uname_len: length of @uname in UTF-16 code units
  * @expected_vi: expected cached stream inode, or NULL
- * @locked_dir: parent directory locked by the VFS, or NULL
  *
  * Refuse removal while the stream is open. If @expected_vi is non-NULL, it
  * must be the inode currently associated with the named attribute.
@@ -1118,8 +1160,7 @@ int ntfs_stream_put(struct inode *vi)
  * errno.
  */
 int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
-		u32 uname_len, struct inode *expected_vi,
-		struct inode *locked_dir)
+		u32 uname_len, struct inode *expected_vi)
 {
 	struct inode *attr_vi;
 	struct ntfs_inode *attr_ni;
@@ -1172,8 +1213,6 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 	mutex_unlock(&ni->mrec_lock);
 
 	err = ntfs_stream_finish_remove(attr_vi);
-	if (!err)
-		ntfs_update_base_time_for_dir(ni, locked_dir);
 	iput(attr_vi);
 	return err;
 
@@ -1483,8 +1522,7 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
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
index 8d9dc955999e..6163e950a80f 100644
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
 
@@ -1206,7 +1207,21 @@ static int ntfs_delete(struct ntfs_inode *ni, struct ntfs_inode *dir_ni,
 	}
 
 	ntfs_attr_put_search_ctx(actx);
-	if (need_lock == true) {
+	if (need_lock) {
+		struct inode *vi = VFS_I(ni);
+		struct timespec64 now;
+
+		if (S_ISDIR(vi->i_mode)) {
+			now = current_time(vi);
+			inode_set_atime_to_ts(vi, now);
+			inode_set_mtime_to_ts(vi, now);
+		} else {
+			struct inode *dir = VFS_I(dir_ni);
+
+			now = inode_set_ctime_current(dir);
+			inode_set_mtime_to_ts(dir, now);
+			inode_set_ctime_to_ts(vi, now);
+		}
 		mutex_unlock(&dir_ni->mrec_lock);
 		mutex_unlock(&ni->mrec_lock);
 		if (link_count_zero)
@@ -1263,9 +1278,7 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 	if (err)
 		goto out;
 
-	inode_set_mtime_to_ts(dir, inode_set_ctime_current(dir));
 	mark_inode_dirty(dir);
-	inode_set_ctime_to_ts(vi, inode_get_ctime(dir));
 	if (vi->i_nlink)
 		mark_inode_dirty(vi);
 out:
@@ -1355,11 +1368,6 @@ static int ntfs_rmdir(struct inode *dir, struct dentry *dentry)
 	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 
 	err = ntfs_delete(ni, NTFS_I(dir), uname, uname_len, true);
-	if (err)
-		goto out;
-
-	inode_set_mtime_to_ts(vi, inode_set_atime_to_ts(vi, current_time(vi)));
-out:
 	kmem_cache_free(ntfs_name_cache, uname);
 	return err;
 }
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 6d741102b524..125ff156a576 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -39,6 +39,14 @@ int ntfs_unlink_named_stream(struct inode *dir, struct dentry *dentry);
 
 void ntfs_set_default_dentry_ops(struct super_block *sb);
 
+/* Directory set-ID bits would trigger privilege removal on stream writes. */
+static inline umode_t ntfs_stream_mode(umode_t mode)
+{
+	if (S_ISDIR(mode))
+		mode &= ~(S_ISUID | S_ISGID);
+	return (mode & ~S_IFMT) | S_IFREG;
+}
+
 void ntfs_stream_inode_refresh(struct inode *inode);
 int ntfs_stream_inode_validate(struct inode *inode);
 void ntfs_stream_update_base_time(struct ntfs_inode *base_ni);
@@ -46,8 +54,7 @@ bool ntfs_stream_unlinked(struct ntfs_inode *base_ni,
 		const __le16 *name, u32 name_len);
 int ntfs_stream_put(struct inode *inode);
 int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *name,
-		u32 name_len, struct inode *expected_inode,
-		struct inode *locked_dir);
+		u32 name_len, struct inode *expected_inode);
 
 int ntfs_stream_validate_for_mutation(struct inode *inode, bool nowait);
 long ntfs_ioctl_stream_read(struct file *file, unsigned long arg);
@@ -66,6 +73,7 @@ int ntfs_file_open(struct inode *inode, struct file *file);
 int ntfs_file_release(struct inode *inode, struct file *file);
 int ntfs_file_fsync(struct file *file, loff_t start, loff_t end,
 		int datasync);
+int ntfs_check_stream_size(struct inode *vi, loff_t size);
 int ntfs_setattr_size(struct inode *inode, struct iattr *attr);
 void ntfs_pagecache_zero_eof(struct inode *vi, loff_t to);
 loff_t ntfs_file_llseek(struct file *file, loff_t offset, int whence);
-- 
2.25.1

