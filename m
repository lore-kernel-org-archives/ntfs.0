Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113674;
	b=WXkmx+YmwZN7J64xWNDoyjIebTDKmZGui5CabsAtoDNUStBpjPA/UQ2nvbitUtmgnSXS
	 D+0EtYNE0Z4OSJyI7rIZkVQbg6PyemiCQRzcZ9HQYb4RzhBleA2mIw3AD7S1EswnNkVGm
	 UZDMdck7HjM5R34dQzR3ZFjy1R9iYUEHNUvSbxc9ftfOgYBlOBT0jkEC3KSy48vPjbwui
	 gmMLGk1hxILUac+tuWe3rWV5smpGHCIpNoF3TQKVxMxUlJxlUm61+a0QX/0xBunDpI7dt
	 AvsMGPkSa3hbh1ctL8dXUM2cMLzDoYlEzd5BFA+KYhEIa/7dd0bpG0wjhbwcqvmq5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113674;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rdgrYAvOFPMsAhZ/YuEl4hhuY16JIaZqZCf3M39qh54=;
	b=MZ5Wt493K84HqKw96ZWUWHIPd8f6xEl02ZqpQoCGCK07bYV4gaSYOMOCdJt12hmGZSbP
	 /tFBGkjFkAk/H7yywHgZFuSZE1zvrdPoMg3H3RjEDPXXtIXYDwZpyuK75lLyFOSfqvmxW
	 bBLhKPajW4Myw3dTpjWUW+qupFoUWyjGnnA6q84wxVFezEzu7cYEVNzzndemHgkx2BWvK
	 fH/XuD871pY6e/Q61EygiPlQMN8krhK/3USut5xC6AXt93qu3OqjeBzTxQEGVrqBOIXh+
	 mb+RR+6Nhd5EZfk6xiTccX/Au4MiK0Bohfjpb4JPcigHoqLUpvH+//yqJCRxC/bteyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g8LJ+0xa;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D9C606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g8LJ+0xa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=rd
	grYAvOFPMsAhZ/YuEl4hhuY16JIaZqZCf3M39qh54=; b=g8LJ+0xar6qCgA2ud3
	wVkl8o2T4Hb48hjFfZD9bR/MKB+owTFYDf5U0wPYtf3BrK6HCxD/qazfea3SDM7u
	BxagNJhUa/QKcQZ2B5qzYWvqEjHKG5Dn5wy7uDzxCUkw1V5PLiq0gHtzBIkEhAQe
	c4H6tuy/NIGVV2FLHFJkV1r8w=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S7;
	Tue, 01 Dec 2026 16:27:31 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 05/18] ntfs: trace file size changes and fallocate operations
Date: Tue,  1 Dec 2026 16:27:11 +0800
Message-Id: <20261201082724.1167008-6-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>
References: <20261201082724.1167008-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFWrWry8ZFWkXr48Gr45KFg_yoWxAryrpa
	yDZ3s3Kw4xXr9rKws3tr4Yqw45Za97WrWUKry7W343A3Wvgr1DKF47trW0gFZ5t395Aw1F
	qFn0yrW5WF1UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_fHUfUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RO7U2sOhPN0fAAA3I

From: Dandan Wu <wudandan@kylinos.cn>

Trace setattr size changes and fallocate entry/exit to diagnose range
changes that do not go through write_iter. Record old/requested sizes,
fallocate mode and range, and the return value, including early errors.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/file.c       | 38 +++++++++++++-------
 fs/ntfs/ntfs_trace.h | 82 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index fa0786e60b08..ff7929760a4c 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -469,20 +469,24 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 	int err;
 	loff_t old_size = vi->i_size;
 
-	if (stream && NVolShutdown(ni->vol))
-		return -EIO;
+	trace_ntfs_setattr_size_enter(ni, old_size, attr->ia_size, 0);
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
 
@@ -534,6 +538,8 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 	if (!err && stream)
 		ntfs_stream_update_base_time(base_ni);
 
+trace_out:
+	trace_ntfs_setattr_size_exit(ni, old_size, attr->ia_size, err);
 	return err;
 }
 
@@ -1494,11 +1500,16 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	int err = 0;
 	loff_t old_size, new_size;
 
-	if (mode & ~(NTFS_FALLOC_FL_SUPPORTED))
-		return -EOPNOTSUPP;
+	trace_ntfs_fallocate_enter(ni, offset, len, mode, 0);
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
@@ -1508,23 +1519,24 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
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
@@ -1577,6 +1589,8 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	}
 
 	inode_unlock(vi);
+trace_out:
+	trace_ntfs_fallocate_exit(ni, offset, len, mode, err);
 	return err;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index da864c20d49b..cb9437d2e710 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -422,6 +422,88 @@ DEFINE_EVENT(ntfs_io_done_class, name, \
 
 DEFINE_NTFS_IO_DONE_EVENT(ntfs_dio_write_end_io);
 
+DECLARE_EVENT_CLASS(ntfs_fallocate_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t offset, loff_t length, int mode,
+		 int error),
+	TP_ARGS(ni, offset, length, mode, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, offset)
+		__field(loff_t, length)
+		__field(int, mode)
+		__field(int, error)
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
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s offset %lld length %lld mode 0x%x error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->offset, __entry->length, __entry->mode, __entry->error)
+);
+
+#define DEFINE_NTFS_FALLOCATE_EVENT(name) \
+DEFINE_EVENT(ntfs_fallocate_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t offset, loff_t length, int mode, \
+		 int error), \
+	TP_ARGS(ni, offset, length, mode, error))
+
+DEFINE_NTFS_FALLOCATE_EVENT(ntfs_fallocate_enter);
+DEFINE_NTFS_FALLOCATE_EVENT(ntfs_fallocate_exit);
+
+DECLARE_EVENT_CLASS(ntfs_size_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t old_size, loff_t new_size, int error),
+	TP_ARGS(ni, old_size, new_size, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, old_size)
+		__field(loff_t, new_size)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->old_size = old_size;
+		__entry->new_size = new_size;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s old_size %lld new_size %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->old_size, __entry->new_size, __entry->error)
+);
+
+#define DEFINE_NTFS_SIZE_EVENT(name) \
+DEFINE_EVENT(ntfs_size_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t old_size, loff_t new_size, int error), \
+	TP_ARGS(ni, old_size, new_size, error))
+
+DEFINE_NTFS_SIZE_EVENT(ntfs_setattr_size_enter);
+DEFINE_NTFS_SIZE_EVENT(ntfs_setattr_size_exit);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

