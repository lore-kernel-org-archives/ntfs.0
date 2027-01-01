Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807180;
	b=auU0dePd7tJL7LLe1eHZfZI7oT2WVlFtrcwHmKQJpcqGFNa9hfGJta9+au2Ew4xrIOIg
	 Co3v1C1UPDw4xn922aH7ueBDSrHazmHIMTzk+6VepE0IZCajq7zZmYiQFUHOL4GRDPkxD
	 eFjTZr4qVmQIGhxDb2sBT+HWHX2V6wDho1rV+E7jB+4hx+ypuBztykYQnjBCNR3LkE6Pl
	 NtlduM3IKZFecMMEGqbs6eaPuDb54vWwNqXsQP2FOcxoqOuS9tIuAI4Kj7kD4TFkCWSg2
	 wS6aeIwEKCcIjrgtRwCT/YBARnIMhjewtPv8S+PYM8Sa8L2W3/Gdkt0N2i+6cXRSEMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807180;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=255uT5JvoBfbkSUuyKjyH1sfMC+SPW5t/+Odie6UzeA=;
	b=dc38x18RKrpkAo4/XzWIO1mu6/y/kknOglCrF6RMcv2dgTo+rTg+/FC0BHuF5IBB8Xyj
	 zoUt0Rft/ilpPmx6k1z+dKhnEwxXOrnc7vwJyT/sMVN4ehI3VpgQ6msixOAspNYXb48bk
	 oLZ8ie0cpGkPEzg6049zef/nIiHJqDLvZlrAV9AoiPYSS/p1mG2QLjCLw0AfYTr3CfOj3
	 Zrb1wX4y7CZOvNecvHER3mB5GZrnVirXScu+WE2rIq6V2sKLKccgSx75TOUHNAF3lsEaF
	 0JxPJJksbG6LEyVbRAxT8VZ7PPxgodGFTl7kB8jWizeT1r+BXt4IGaeOXWLikMufs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=i9HUoswL;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE112606A683
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 12:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE112606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=i9HUoswL
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f361aef;
	Fri, 1 Jan 2027 20:39:28 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] ntfs: fix recursive locking and self-deadlock in named stream paths
Date: Fri,  1 Jan 2027 12:39:27 +0000
Message-Id: <20270101123927.901984-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d143248d03a2kunm9dfae899ae54f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEhLVhpJGUodSh8fGB1KGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=i9HUoswLL6qk/sXenA4XjmusyRZYkTErquobPmaq3pQFSy62uvdoswYRAuuA9I2AX1DI9zf/GW3I2ULTEDDKOwgMRz8BWhGMB8ilMThMphGYkfN3PSDRO6liwqyL8S1TuSwbBdW+cOJc7Yr2vz4h5RmFhfL+7ktn2879IpvvuEY=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=255uT5JvoBfbkSUuyKjyH1sfMC+SPW5t/+Odie6UzeA=;
	h=date:mime-version:subject:message-id:from;

NTFS allows named $DATA streams on both regular files and directories.
When creating or unlinking a pathname named stream (mounted with
streams_interface=windows), the VFS caller holds the parent directory's
i_rwsem with subclass I_MUTEX_PARENT (&type->i_mutex_dir_key/1).

ntfs_create_named_stream() (and ntfs_remove_named_stream()) calls
ntfs_stream_update_base_time(), which acquires base_vi->i_rwsem using
inode_lock_nested(base_vi, I_MUTEX_PARENT). When base_vi is a
subdirectory, it shares &type->i_mutex_dir_key and triggers a lockdep
recursive locking warning on subclass I_MUTEX_PARENT:

  WARNING: possible recursive locking detected
  syz.1.240/1213 is trying to acquire lock:
  (&type->i_mutex_dir_key#9/1){+.+.}-{4:4}, at: ntfs_create_named_stream+0x986/0xcc0
  but task is already holding lock:
  (&type->i_mutex_dir_key#9/1){+.+.}-{4:4}, at: lookup_open+0x41d/0x1cc0

Furthermore, because . and .. are not rejected as base names in
ntfs_stream_path_parse() and the root directory (FILE_root) contains a
self-referential . entry in its $I30 index (while windows_names is off
by default), opening .:stream with O_CREAT resolves base_vi == dir and
deadlocks on dir->i_rwsem on the same thread. A crafted $I30 entry
pointing back to dir_ino->mft_no has the same effect.

Updating ctime/mtime via inode_set_ctime_current() and marking the inode
dirty via mark_inode_dirty() do not require base_vi->i_rwsem (and MFT
writeback serializes on mrec_lock), while several callers of
ntfs_stream_update_base_time() already hold stream or parent inode
locks. Drop the unnecessary base_vi inode lock in
ntfs_stream_update_base_time(), reject . and .. base names in
ntfs_stream_path_parse(), and reject self-referential directory entries
in ntfs_stream_lookup_inode_by_name().

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance and tested on mainline
72b3a0e6557f (CONFIG_NTFS_FS=y, CONFIG_PROVE_LOCKING=y, KASAN) across
subdirectory named-stream create/write/read/unlink, regular file named
streams, and -EINVAL rejection of dot/dotdot base names with zero
lockdep warnings or hangs. An LLM assistant was used to help minimize
the standalone reproducer and draft the patch/changelog; all changes
were manually reviewed and verified in QEMU/KVM. A standalone reproducer
has been sent privately to the NTFS maintainers.

 fs/ntfs/named_stream.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8ad2fc37751e..2848734c1524 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -86,17 +86,14 @@ void ntfs_stream_inode_refresh(struct inode *vi)
  * ntfs_stream_update_base_time() - Update base timestamps after a stream change
  * @base_ni: base inode containing the stream attribute
  *
- * Update the base inode's mtime and ctime and mark it dirty. The helper takes
- * the base inode lock.
+ * Update the base inode's mtime and ctime and mark it dirty.
  */
 void ntfs_stream_update_base_time(struct ntfs_inode *base_ni)
 {
 	struct inode *base_vi = VFS_I(base_ni);
 
-	inode_lock_nested(base_vi, I_MUTEX_PARENT);
 	inode_set_mtime_to_ts(base_vi, inode_set_ctime_current(base_vi));
 	mark_inode_dirty(base_vi);
-	inode_unlock(base_vi);
 }
 
 /*
@@ -207,6 +204,10 @@ int ntfs_stream_path_parse(struct ntfs_volume *vol,
 
 	path->base_name = (const char *)qname->name;
 	path->base_len = colon - qname->name;
+	if ((path->base_len == 1 && path->base_name[0] == '.') ||
+	    (path->base_len == 2 && path->base_name[0] == '.' &&
+	     path->base_name[1] == '.'))
+		return -EINVAL;
 	path->stream_name = (const char *)colon + 1;
 	path->stream_len = qname->name + qname->len - colon - 1;
 	return 1;
@@ -274,6 +275,8 @@ struct inode *ntfs_stream_lookup_inode_by_name(struct inode *dir_ino,
 
 	if (IS_ERR_MREF(mref))
 		return ERR_PTR(MREF_ERR(mref));
+	if (MREF(mref) == NTFS_I(dir_ino)->mft_no || MREF(mref) == FILE_root)
+		return ERR_PTR(-EIO);
 
 	inode = ntfs_iget(vol->sb, MREF(mref));
 	if (IS_ERR(inode))
-- 
2.34.1

