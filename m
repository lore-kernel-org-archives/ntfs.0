Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226660;
	b=vaGDwtRoM5X0aTXClgEQcklIkCwxvVA8djtcl2s5fJ8G8C4DqxsScXrwlIWWt58ZFGIg
	 Mi3aP1jHD1CdF/XM+965D9cr2IWWi1iPJYwXe9gQ4vEgaiGr5PUnmNFqMpT6e1OeFINtr
	 eeiVAkFKQ9BYPEHHCveSGFGZvOCihj5hjopRJ9t7K/fd8Nz5IDsyLCUaCxVa3898pwNnO
	 pePpcrIh6NNqLkKv+TAl6dw3br7Xz3z6xIQoG0UohrErhBf174jNgLaOd+lTpjNvInOhL
	 9vaB+A5dvXq/7/nw65a6vBupOlW/2QJ1LjoI3JaV5lizbIhNu0gEt6aBGH1Gi4glk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226660;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=mBeD+ZopRiV2ntoN34EO2ayYlM6dlI68qjEHXI0HmYc=;
	b=MYDbnfCvQJImW0fnQ4euo9efrCsF+GWFXGK4+xIjlQ5/c3ue1Xt5UQoVbBB6U+SIWq+j
	 sc080/xNKclK5gF1qSd/cwas7xWiJMZhvfg937MEPcx45FnAWfUgUEKx6cfeMs3CZigfD
	 LBQ1sqcM6qJHorb3nTf662ihyRZK/hmsuyHFbHN0IkPAyr2bfYkv70NrH1DJp6g5ze+ng
	 B3/bouHvLkPcYXmf1OUTHREjGQiZaAPBLGtSOligPIyR2dJCEEr/TM4xCSE9EAhl9cEI/
	 b/FgnGO2ssXdWea8jU38RSfe7y1edKf2kies7WLcLs0PQsCQiGP7SkIMgWutFEkJ52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fllEuHVF;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E275606A327
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E275606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fllEuHVF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mB
	eD+ZopRiV2ntoN34EO2ayYlM6dlI68qjEHXI0HmYc=; b=fllEuHVFxUduDXlEVT
	Lo0OSKzQoPcGQlLAYgcKbQbO+H3YbDUl4E784Zfnwgz70aN3H14IFKropzgeaZ5M
	1+EfLxbozJHxXkBhs7n37WslSPZ/8gDVsLXS+K83N+KIKi2PU+iXVCMSWYzfTWoG
	AEyp7MqRwO4m87vOYGvwmSj4U=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9iNgB9ro2RNOQ--.64028S5;
	Mon, 14 Dec 2026 13:37:27 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 03/16] ntfs: trace file size changes and fallocate operations
Date: Mon, 14 Dec 2026 13:37:02 +0800
Message-Id: <20261214053715.1367049-4-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214053715.1367049-1-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3v9iNgB9ro2RNOQ--.64028S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFWxXF1rCw4rJF4UAr47Jwb_yoW3uF1xpF
	W7Zas3Kw4xJF9rKws7tr4Yvw4ava4xCrWUKry7W343A3Wvgr1DKF47trWj9F9Yyr9Yyw1S
	qFs0k3s8u3WUXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRGFAAUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RjogGsfgJgoowAA3+

From: Dandan Wu <wudandan@kylinos.cn>

Trace setattr size changes and fallocate requests with their return
values, including early errors. Record old and requested sizes for
setattr, and the range and mode for fallocate.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/file.c       | 38 +++++++++++------
 fs/ntfs/ntfs_trace.h | 97 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 123 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3f062eb74132..2e1b669fb9a9 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -487,26 +487,30 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	bool stream = ntfs_inode_is_named_stream(ni);
 	int err;
 	loff_t old_size = vi->i_size;
 
-	if (stream && NVolShutdown(ni->vol))
-		return -EIO;
+	trace_ntfs_setattr_size_enter(ni, old_size, attr);
+	if (stream && NVolShutdown(ni->vol)) {
+		err = -EIO;
+		goto trace_out;
+	}
 
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
 		ntfs_warning(
 			vi->i_sb,
 			"Changes in inode size are not supported yet for %s files.",
 			NInoEncrypted(ni) ? "encrypted" : "compressed");
-		return -EOPNOTSUPP;
+		err = -EOPNOTSUPP;
+		goto trace_out;
 	}
 
 	err = inode_newsize_ok(vi, attr->ia_size);
 	if (err)
-		return err;
+		goto trace_out;
 
 	inode_dio_wait(vi);
 
 	/*
 	 * Serialize with page faults and pagecache instantiation so that
 	 * readers cannot observe the size change until the attribute
@@ -557,12 +561,14 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 
 out_unlock_mapping:
 	filemap_invalidate_unlock(vi->i_mapping);
 	if (!err && stream)
 		ntfs_stream_update_base_time(base_ni);
 
+trace_out:
+	trace_ntfs_setattr_size_exit(ni, err);
 	return err;
 }
 
 /*
  * ntfs_setattr
  *
@@ -1701,43 +1707,49 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
 	bool stream = ntfs_inode_is_named_stream(ni);
 	int err = 0;
 	loff_t old_size, new_size;
 
-	if (mode & ~(NTFS_FALLOC_FL_SUPPORTED))
-		return -EOPNOTSUPP;
+	trace_ntfs_fallocate_enter(ni, offset, len, mode);
+	if (mode & ~(NTFS_FALLOC_FL_SUPPORTED)) {
+		err = -EOPNOTSUPP;
+		goto trace_out;
+	}
 
-	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni))
-		return -EOPNOTSUPP;
+	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
+		err = -EOPNOTSUPP;
+		goto trace_out;
+	}
 
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
 	if (NInoNonResident(ni) && !NInoFullyMapped(ni)) {
 		down_write(&ni->runlist.lock);
 		err = ntfs_attr_map_whole_runlist(ni);
 		up_write(&ni->runlist.lock);
 		if (err)
-			return err;
+			goto trace_out;
 	}
 
 	err = ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 	if (err)
-		return err;
+		goto trace_out;
 
 	inode_lock(vi);
 	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni)) {
 		inode_unlock(vi);
-		return -EOPNOTSUPP;
+		err = -EOPNOTSUPP;
+		goto trace_out;
 	}
 	if (stream) {
 		err = ntfs_stream_validate_for_mutation(vi, false);
 		if (err) {
 			inode_unlock(vi);
-			return err;
+			goto trace_out;
 		}
 	}
 	old_size = i_size_read(vi);
 
 	inode_dio_wait(vi);
 	/* Take invalidate_lock for all fallocate operations to prevent races */
@@ -1782,12 +1794,14 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 			inode_set_mtime_to_ts(vi, inode_set_ctime_current(vi));
 			mark_inode_dirty(vi);
 		}
 	}
 
 	inode_unlock(vi);
+trace_out:
+	trace_ntfs_fallocate_exit(ni, err);
 	return err;
 }
 
 const struct file_operations ntfs_file_ops = {
 	.llseek		= ntfs_file_llseek,
 	.read_iter	= ntfs_file_read_iter,
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index ebaa5dc1319f..c299f13a5643 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -192,12 +192,39 @@ TRACE_EVENT(ntfs_cluster_free_exit,
 		  __entry->attr_type,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)), __entry->freed,
 		  __entry->error)
 );
 
+DECLARE_EVENT_CLASS(ntfs_inode_error_class,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->error)
+);
+
 TRACE_EVENT(ntfs_cluster_free_run,
 	TP_PROTO(struct ntfs_volume *vol, const struct runlist_element *rl,
 		 int error),
 	TP_ARGS(vol, rl, error),
 	TP_STRUCT__entry(
 		__field(s64, vcn)
@@ -215,12 +242,82 @@ TRACE_EVENT(ntfs_cluster_free_run,
 	),
 	TP_printk("dev %d:%d vcn %lld lcn %lld length %lld error %d",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->vcn,
 		  __entry->lcn, __entry->length, __entry->error)
 );
 
+TRACE_EVENT(ntfs_fallocate_enter,
+	TP_PROTO(struct ntfs_inode *ni, loff_t offset, loff_t length, int mode),
+	TP_ARGS(ni, offset, length, mode),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, offset)
+		__field(loff_t, length)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, mode)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->offset = offset;
+		__entry->length = length;
+		__entry->mode = mode;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s offset %lld length %lld mode 0x%x",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->offset, __entry->length, __entry->mode)
+);
+
+TRACE_EVENT(ntfs_setattr_size_enter,
+	TP_PROTO(struct ntfs_inode *ni, loff_t old_size, const struct iattr *attr),
+	TP_ARGS(ni, old_size, attr),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, old_size)
+		__field(loff_t, new_size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->old_size = old_size;
+		__entry->new_size = attr->ia_size;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s old_size %lld new_size %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->old_size, __entry->new_size)
+);
+
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_fallocate_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_setattr_size_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

