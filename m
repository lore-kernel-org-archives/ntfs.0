Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819285;
	b=4k2NuqUHXnFfBVqLAToaHxBwspm3KHHnVol5/munjHKMNRpDZlqbiW9he1jIg9P5sf5h
	 qtjkeDAXXWimuHPaQHy/QC6u7uoQ0Ldv3TfNLqW5MHSZEMbSNWGt/ImOZQdLu1XdkY7v7
	 6CMwklJxXeMlwn8C2EDIgkQOY5K1+8Fl2kAYkv3cbzgkjsjk1AINrhGC5SD9rEyefaJpS
	 qnfuaHVu4LbjlIi3g0CCY6gK2M270hNfBHGWNT3QrKOPT45SNTVqBimLHp8AGkBPfHXtz
	 p2mwx2qPS9WRTOPblMLDq0E+1V0KcjGfM3NcrJYN8ldSe0Rt8FE9ZIY5WKqyl2TjohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819285;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7bTnbf5gFZ5YM8iUBzZ5bvSGUGo49fPOcKYnyTLHuSE=;
	b=q85rEoiRhf4x6DQ81x9PrUkxtKRNlcPawQI18kVPIg+AimKmU7EMH/52Ins4nJyGev9W
	 Qf+Ew6V3XPop7tTI86GIGR73jfWv3bOI3ujJW82gsjRKNP8+sKuYx8LykikCKdCgjnDrY
	 jtx+I65jqJmlx+KKN+OtEIpjn35NKlnsL5cTIIb/b1xSGm5D+H+nUyU55DBVAQfnAc3ji
	 tTo56g2p5Ks8tOxVVxagNDFQay20R5glxR8K9nnXkwj1CJAvGGh34ck7AjgnzufXWuBzD
	 d05KXcubJj5SubC/e1NyuWmkRGaBdqJAj7xsYLzE7w4t2W53mH7PIT230lUuRho8OVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fIrfO4xB;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBEA606A32D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 12:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBEA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fIrfO4xB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=7b
	Tnbf5gFZ5YM8iUBzZ5bvSGUGo49fPOcKYnyTLHuSE=; b=fIrfO4xBF76SZvXC+B
	W3cJm17JZ/WAIPb2wqrzLVkrDmA6qFvrp1003C5brjd+e4fAesXCnGAcggOCugT5
	VVZ/VjdP2Xnd5EU1JbKQOoI65CSGKQQ7na4SC396JnJ/7mOwf+qQmsfF8Ip5KsQL
	Ix2VFHt2AF7U7k0yC7FXVN9ZI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnDnw_SRlr_bpsKw--.3167S2;
	Wed, 09 Dec 2026 20:27:44 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>
Cc: Willem de Bruijn <willemb@google.com>,
	ntfs@lists.linux.dev
Subject: [PATCH v3] ntfs: enforce the immutable flag on writes through open files
Date: Wed,  9 Dec 2026 12:27:43 +0000
Message-Id: <20261209122743.3833076-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axjflsMU1PlcRZlR@hyunchul-PC02>
References: <20261207144346.4092768-1-shawnq1@163.com> <f994094a-ea7c-432e-9d2b-154ec5348e0e@163.com> <ae0d2c4a624b152c3062da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com> <axjflsMU1PlcRZlR@hyunchul-PC02>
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
X-CM-TRANSID:PygvCgDnDnw_SRlr_bpsKw--.3167S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfJr1xZF4xuryrXw15uw15urg_yoW8AryDGo
	W3Zw4rZw4rZry3C3yj9w1qqayUWayUC395JFWYvrsFvFnrtw1UAw4xGa13ur4xWw1rGr1k
	AryxJan5JFWUJas5n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4iubkUUUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwGDkWsZSUHLlQAA34

ntfs: enforce the immutable flag on writes through open files

Setting FS_IMMUTABLE_FL does not revoke writable PTEs installed by a shared
mapping or stop writes through an already-open file description. Named streams
have separate inodes and mappings, so they can remain writable after the base
file is made immutable.

Check the base inode on data and metadata write paths. When setting the flag,
publish it under mrec_lock before walking cached named streams so new stream
lookups cannot establish writable mappings. Wait for direct I/O, serialize
named-stream writes with the base inode, revoke and flush mappings of the file
and cached streams, then persist the flag while holding the invalidation locks.
Roll back the temporary in-memory flag if flushing or persistence fails.

Fixes: f09c78bd6242 ("ntfs: persist immutable in the $LINUXFLAGS EA")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---

Changes in v3:
- Revoke mappings of cached named streams and serialize ordinary ADS writes
  with the base inode's immutable-flag update.
- Extend the reproducer to test mapped writes and pwrite() through both the
  unnamed data stream and an open ADS.

Testing on ntfs-next commit dfefdcb22d581ba4606caf43720efbca72d6dd59:
- Built baseline and patched x86-64 kernels with the same configuration.
- Baseline: mapped writes and pwrite() succeeded for both streams after setting
  FS_IMMUTABLE_FL; both file contents changed.
- Patched: both mapped writes faulted with SIGBUS, both pwrite() calls returned
  -1/EPERM, and both streams retained their original contents.
- Both guests powered off without a kernel warning, oops, BUG, or panic.

Reproduction: https://gist.github.com/shaos26/ed3e34eb4d6fafc7018f75109a3b9a53

 fs/ntfs/file.c         | 220 ++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs/inode.c        |   6 +-
 fs/ntfs/iomap.c        |  18 +++-
 fs/ntfs/named_stream.c |  14 +++-
 4 files changed, 249 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05b..391462c79fe28 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -179,6 +179,105 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	return 0;
 }
 
+struct ntfs_stream_mapping {
+	struct list_head list;
+	struct inode *inode;
+	bool locked;
+};
+
+static void ntfs_stream_mappings_release(struct list_head *mappings)
+{
+	struct ntfs_stream_mapping *mapping, *next;
+
+	list_for_each_entry_safe(mapping, next, mappings, list) {
+		if (mapping->locked)
+			filemap_invalidate_unlock(mapping->inode->i_mapping);
+		iput(mapping->inode);
+		list_del(&mapping->list);
+		kfree(mapping);
+	}
+}
+
+/*
+ * Lock and unmap cached named-stream mappings before making the base inode
+ * immutable. Named streams have separate address spaces, so invalidating
+ * only the base inode's mapping leaves their existing writable PTEs intact.
+ */
+static int ntfs_stream_mappings_prepare(struct inode *base_vi,
+					struct list_head *mappings)
+{
+	struct ntfs_inode *base_ni = NTFS_I(base_vi);
+	struct ntfs_attr_search_ctx *ctx;
+	struct ntfs_stream_mapping *mapping, *existing;
+	struct inode *put_inode = NULL;
+	int err;
+
+	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	mutex_lock(&base_ni->mrec_lock);
+	while (!(err = ntfs_attrs_walk(ctx))) {
+		struct ntfs_inode *stream_ni;
+		struct inode *stream_vi;
+		struct attr_record *attr = ctx->attr;
+		__le16 *name;
+		bool seen = false;
+
+		if (attr->type != AT_DATA || !attr->name_length)
+			continue;
+
+		name = (__le16 *)((u8 *)attr + le16_to_cpu(attr->name_offset));
+		list_for_each_entry(existing, mappings, list) {
+			stream_ni = NTFS_I(existing->inode);
+			if (stream_ni->name_len == attr->name_length &&
+			    !memcmp(stream_ni->name, name,
+				    attr->name_length * sizeof(*name))) {
+				seen = true;
+				break;
+			}
+		}
+		if (seen)
+			continue;
+
+		stream_vi = ntfs_attr_ilookup(base_vi, AT_DATA, name,
+					      attr->name_length);
+		if (!stream_vi)
+			continue;
+		mapping = kmalloc_obj(*mapping, GFP_NOFS);
+		if (!mapping) {
+			put_inode = stream_vi;
+			err = -ENOMEM;
+			break;
+		}
+
+		mapping->inode = stream_vi;
+		mapping->locked = false;
+		list_add_tail(&mapping->list, mappings);
+	}
+	mutex_unlock(&base_ni->mrec_lock);
+	if (put_inode)
+		iput(put_inode);
+	ntfs_attr_put_search_ctx(ctx);
+	if (err != -ENOENT)
+		goto out_err;
+
+	list_for_each_entry(mapping, mappings, list) {
+		inode_dio_wait(mapping->inode);
+		filemap_invalidate_lock(mapping->inode->i_mapping);
+		mapping->locked = true;
+		unmap_mapping_range(mapping->inode->i_mapping, 0, 0, 0);
+		err = filemap_write_and_wait(mapping->inode->i_mapping);
+		if (err)
+			goto out_err;
+	}
+	return 0;
+
+out_err:
+	ntfs_stream_mappings_release(mappings);
+	return err;
+}
+
 static bool ntfs_is_forced_immutable(struct inode *vi)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
@@ -209,6 +308,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
 	bool forced_immutable;
+	bool set_immutable;
+	LIST_HEAD(stream_mappings);
 	int err;
 
 	if (NVolShutdown(ni->vol))
@@ -239,6 +340,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	forced_immutable = ntfs_is_forced_immutable(vi);
 	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
 		return -EPERM;
+	set_immutable = S_ISREG(vi->i_mode) &&
+		!(vi->i_flags & S_IMMUTABLE) &&
+		(fa->flags & FS_IMMUTABLE_FL);
 
 	if (fa->flags & FS_IMMUTABLE_FL) {
 		new_fl |= S_IMMUTABLE;
@@ -258,15 +362,64 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
+	if (set_immutable) {
+		/*
+		 * Publish the flag before walking named streams. This prevents a
+		 * stream lookup or creation racing with the walk from establishing
+		 * a writable mapping that would not be revoked below.
+		 */
+		mutex_lock(&ni->mrec_lock);
+		inode_set_flags(vi, S_IMMUTABLE, S_IMMUTABLE);
+		mutex_unlock(&ni->mrec_lock);
+
+		/*
+		 * VFS holds the inode lock across this callback, which excludes
+		 * writes through open file descriptions.  Wait for direct I/O and
+		 * serialize with page faults while flushing dirty mappings.  Revoke
+		 * existing shared writable PTEs before persisting the immutable flag.
+		 */
+		inode_dio_wait(vi);
+		filemap_invalidate_lock(vi->i_mapping);
+		unmap_mapping_range(vi->i_mapping, 0, 0, 0);
+		err = filemap_write_and_wait(vi->i_mapping);
+		if (err) {
+			mutex_lock(&ni->mrec_lock);
+			inode_set_flags(vi, 0, S_IMMUTABLE);
+			mutex_unlock(&ni->mrec_lock);
+			filemap_invalidate_unlock(vi->i_mapping);
+			return err;
+		}
+		err = ntfs_stream_mappings_prepare(vi, &stream_mappings);
+		if (err) {
+			mutex_lock(&ni->mrec_lock);
+			inode_set_flags(vi, 0, S_IMMUTABLE);
+			mutex_unlock(&ni->mrec_lock);
+			filemap_invalidate_unlock(vi->i_mapping);
+			return err;
+		}
+	}
+
 	mutex_lock(&ni->mrec_lock);
 	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	if (!err && set_immutable)
+		inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	else if (err && set_immutable)
+		inode_set_flags(vi, 0, S_IMMUTABLE);
 	mutex_unlock(&ni->mrec_lock);
-	if (err)
+	if (err) {
+		ntfs_stream_mappings_release(&stream_mappings);
+		if (set_immutable)
+			filemap_invalidate_unlock(vi->i_mapping);
 		return err;
+	}
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	if (!set_immutable)
+		inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
+	ntfs_stream_mappings_release(&stream_mappings);
+	if (set_immutable)
+		filemap_invalidate_unlock(vi->i_mapping);
 	return 0;
 }
 
@@ -483,6 +636,10 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 	 */
 	if (stream) {
 		filemap_invalidate_lock(vi->i_mapping);
+		if (IS_IMMUTABLE(VFS_I(base_ni))) {
+			err = -EPERM;
+			goto out_unlock_mapping;
+		}
 		err = filemap_write_and_wait(vi->i_mapping);
 		if (err)
 			goto out_unlock_mapping;
@@ -539,6 +696,7 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct iattr *attr)
 {
 	struct inode *vi = d_inode(dentry);
+	struct ntfs_inode *base_ni = ntfs_base_inode(NTFS_I(vi));
 	int err;
 	unsigned int ia_valid = attr->ia_valid;
 	struct ntfs_inode *ni = NTFS_I(vi);
@@ -546,6 +704,8 @@ int ntfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	if (NVolShutdown(vol))
 		return -EIO;
+	if (IS_IMMUTABLE(VFS_I(base_ni)))
+		return -EPERM;
 
 	err = setattr_prepare(idmap, dentry, attr);
 	if (err)
@@ -1054,7 +1214,10 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	struct file *file = iocb->ki_filp;
 	struct inode *vi = file->f_mapping->host;
 	struct ntfs_inode *ni = NTFS_I(vi);
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
+	bool stream = ntfs_inode_is_named_stream(ni);
+	bool base_locked = false;
 	ssize_t ret;
 	ssize_t count;
 	loff_t pos, end;
@@ -1082,6 +1245,12 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	} else
 		inode_lock(vi);
 
+	/* An already-open file must not bypass a later immutable flag. */
+	if (IS_IMMUTABLE(VFS_I(base_ni))) {
+		ret = -EPERM;
+		goto out_lock;
+	}
+
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
 		goto out_lock;
@@ -1106,6 +1275,24 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ret = err;
 		goto out_lock;
 	}
+	if (stream) {
+		struct inode *base_vi = VFS_I(base_ni);
+
+		/* Serialize data writes with an immutable update on the base inode. */
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			if (!inode_trylock_shared(base_vi)) {
+				ret = -EAGAIN;
+				goto out_lock;
+			}
+		} else {
+			inode_lock_shared(base_vi);
+		}
+		base_locked = true;
+		if (IS_IMMUTABLE(base_vi)) {
+			ret = -EPERM;
+			goto out_lock;
+		}
+	}
 
 	/*
 	 * The volume must be marked dirty before the modification is made,
@@ -1166,6 +1353,8 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ntfs_write_rollback(iocb, ret, pos, end, old_init_size,
 				    old_data_size, old_alloc_size);
 out_lock:
+	if (base_locked)
+		inode_unlock_shared(VFS_I(base_ni));
 	inode_unlock(vi);
 	if (ret > 0)
 		ret = generic_write_sync(iocb, ret);
@@ -1175,11 +1364,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 {
 	struct inode *inode = file_inode(vmf->vma->vm_file);
+	struct ntfs_inode *ni = NTFS_I(inode);
 	struct address_space *mapping = inode->i_mapping;
-	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	bool stream = ntfs_inode_is_named_stream(ni);
 	int err;
 	vm_fault_t ret;
 
+	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
+		return VM_FAULT_SIGBUS;
+
 	if (NInoWofCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
@@ -1200,7 +1393,12 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
 	filemap_invalidate_lock_shared(mapping);
+	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni)))) {
+		ret = VM_FAULT_SIGBUS;
+		goto out_unlock_mapping;
+	}
 	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
+out_unlock_mapping:
 	filemap_invalidate_unlock_shared(mapping);
 	sb_end_pagefault(inode->i_sb);
 	return ret;
@@ -1228,10 +1426,14 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		return -EOPNOTSUPP;
 
 	if (vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT)) {
-		struct inode *inode = file_inode(file);
+		struct ntfs_inode *ni = NTFS_I(inode);
 		loff_t from, to;
 		int err;
 
+		/* page_mkwrite runs too late for initialized-size extension. */
+		if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
+			return -EPERM;
+
 		from = ((loff_t)desc->pgoff << PAGE_SHIFT);
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
@@ -1660,6 +1862,8 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 
 	if (mode & ~(NTFS_FALLOC_FL_SUPPORTED))
 		return -EOPNOTSUPP;
+	if (IS_IMMUTABLE(VFS_I(base_ni)))
+		return -EPERM;
 
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni))
 		return -EOPNOTSUPP;
@@ -1680,6 +1884,10 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 		return err;
 
 	inode_lock(vi);
+	if (IS_IMMUTABLE(VFS_I(base_ni))) {
+		inode_unlock(vi);
+		return -EPERM;
+	}
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
 		inode_unlock(vi);
 		return -EOPNOTSUPP;
@@ -1696,6 +1904,10 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	inode_dio_wait(vi);
 	/* Take invalidate_lock for all fallocate operations to prevent races */
 	filemap_invalidate_lock(vi->i_mapping);
+	if (stream && IS_IMMUTABLE(VFS_I(base_ni))) {
+		err = -EPERM;
+		goto out;
+	}
 
 	switch (mode & FALLOC_FL_MODE_MASK) {
 	case FALLOC_FL_ALLOCATE_RANGE:
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f8..041e579c5c95f 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2647,10 +2647,14 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 				 const loff_t new_size)
 {
+	struct ntfs_inode *ni = NTFS_I(vi);
 	int err;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
+		err = -EPERM;
+	else
+		err = __ntfs_extend_initialized_size(vi, offset, new_size);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8124c5f627008..14608d0cd7c38 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -661,7 +661,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 }
 
 static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
-		struct iomap *iomap)
+		struct iomap *iomap, int ntfs_iomap_flags)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
 	struct ntfs_inode *mrec_ni = ntfs_inode_is_named_stream(ni) ?
@@ -672,6 +672,13 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
 	int err = 0;
 	char *kattr;
 
+	if (ntfs_inode_is_named_stream(ni) &&
+	    !(ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK) &&
+	    IS_IMMUTABLE(VFS_I(mrec_ni))) {
+		err = -EPERM;
+		goto out;
+	}
+
 	ctx = ntfs_attr_get_search_ctx(mrec_ni, NULL);
 	if (IS_ERR(ctx)) {
 		err = PTR_ERR(ctx);
@@ -717,6 +724,12 @@ static int ntfs_write_iomap_begin_non_resident(struct inode *inode, loff_t offse
 			ntfs_base_inode(ni) : ni;
 
 	mutex_lock(&mrec_ni->mrec_lock);
+	if (ntfs_inode_is_named_stream(ni) &&
+	    !(ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK) &&
+	    IS_IMMUTABLE(VFS_I(mrec_ni))) {
+		mutex_unlock(&mrec_ni->mrec_lock);
+		return -EPERM;
+	}
 
 	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN)
 		return  ntfs_write_simple_iomap_begin_non_resident(inode, offset,
@@ -742,7 +755,8 @@ static int __ntfs_write_iomap_begin(struct inode *inode, loff_t offset,
 		mrec_ni = ntfs_inode_is_named_stream(ni) ?
 				ntfs_base_inode(ni) : ni;
 		mutex_lock(&mrec_ni->mrec_lock);
-		return ntfs_write_iomap_begin_resident(inode, offset, iomap);
+		return ntfs_write_iomap_begin_resident(inode, offset, iomap,
+				ntfs_iomap_flags);
 	}
 	return  ntfs_write_iomap_begin_non_resident(inode, offset, length, flags,
 						    iomap, ntfs_iomap_flags);
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8d5c8a32741d9..bc4973a15c7c6 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -799,7 +799,10 @@ int ntfs_stream_validate_for_mutation(struct inode *inode, bool nowait)
 	} else {
 		mutex_lock(&base_ni->mrec_lock);
 	}
-	err = ntfs_stream_inode_validate(inode);
+	if (IS_IMMUTABLE(VFS_I(base_ni)))
+		err = -EPERM;
+	else
+		err = ntfs_stream_inode_validate(inode);
 	mutex_unlock(&base_ni->mrec_lock);
 	return err;
 }
@@ -1141,6 +1144,10 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 	}
 
 	mutex_lock(&ni->mrec_lock);
+	if (IS_IMMUTABLE(VFS_I(ni))) {
+		err = -EPERM;
+		goto out_unlock;
+	}
 	if (NInoBeingDeleted(ni) || !VFS_I(ni)->i_nlink) {
 		err = -ENOENT;
 		goto out_unlock;
@@ -1535,7 +1542,10 @@ static long ntfs_ioctl_stream(struct file *filp, unsigned long arg,
 		inode_dio_wait(stream_vi);
 		/* Exclude faults before taking MFT record and folio locks. */
 		filemap_invalidate_lock(stream_vi->i_mapping);
-		err = inode_newsize_ok(stream_vi, pos + data_size);
+		if (IS_IMMUTABLE(base_vi))
+			err = -EPERM;
+		else
+			err = inode_newsize_ok(stream_vi, pos + data_size);
 		if (!err) {
 			ret = ntfs_inode_attr_pwrite(stream_vi, pos, data_size,
 					req->buffer + req->name_len, false);

