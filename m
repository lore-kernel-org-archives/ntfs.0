Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783797;
	b=UinzErYRvjRF1vRU9dqMFBmmfuXmKeDLtzzg7ywhkIvFHJXpxDmDMwV0vlTcM1EOhwMO
	 Iywdw59KP7KRkw5UU2WOcMIMJBh1x8r8sCvpR5RlGRmyj+oALGqAUkT1q+EvlYr6NbHk4
	 BQh5sFKEDDdg7KX2LcYY9JA2fASbG50bHG+ILOXIWad3LRV++dF1gdzMqmkQSW5Tg7/g3
	 mva+Tu5iCFsnop6Y4K5GYBIXd2BokfF2Il4UNBsBUe/ZQ2jDvtxTSv2Sp/O3fTJDSEVJc
	 C4QxdqjQ8SZIbTOxikNN5lQvO5OIfTH0tlNRnjp2u3TFmoEcnOFRy+HUsJwRsVOwhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783797;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=E0noHPKgWD1d7BIU+zr1nICpjykm49TPtYuyfSl+yO0=;
	b=x5YF3nCqZz1PNFYyPkn1khNsiRQ7cHzhrVeMy7OmiitN6v/oi+/bv/4JnVg1SPd870V2
	 JGakByO79cTS93lOjovZr1u93T96b7pNthdK2J2s43mRAWqrRwvu2PBK50LQ3xh4rAauB
	 0p+xCEE5rvVlCJAeKIM7Mwh2eg0u7FJyQyheFMXMtnpd3YrIg0ez8R/p8MfoGDP7maJoC
	 Ye5xU0lefiw26U3bgHfJVs3natOyA4pxzql5Wk33uP/RnX84X/fDBaSemMMeFIJq8mD6k
	 E++My95ry1stzYwihG3m/Zce1yET73ti2f2Il9/E4hB4q0FkBJkvXkNNKWfJ/b1Cm9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=huqd+cug;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF25606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=huqd+cug
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=E0
	noHPKgWD1d7BIU+zr1nICpjykm49TPtYuyfSl+yO0=; b=huqd+cugk3YUBUd7Jt
	BaTpSrQgiNS6KQxpV7iMNDCapHtVZbaORdkF7B7gsDwRvXarq1mX4NdyZ71mBBu/
	inbNi/LSGNGUAat0MwkCJh3nrWK7/42TAf+OMTZUV18q7lW6JnCz8WeUlaiVcawa
	fUL6MguIe3pIibIlT3grjts28=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S5;
	Wed, 09 Dec 2026 10:36:25 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 03/16] ntfs: trace file size changes and fallocate operations
Date: Wed,  9 Dec 2026 10:35:57 +0800
Message-Id: <20261209023610.1469006-4-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209023610.1469006-1-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFW7XF1rJF47Ar4xuFy8Krg_yoWxCF1kpa
	yUZas3Kw48Jr9rKws3tr4Ygw4ava97CrWUKry7W3sxA3Wvgr1DKa17trWv9r9Yy3sYyw1S
	qFs0krZ8W3WUXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jlrWwUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6gm6UmsYvql4HwAA3I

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
index 281c44a1ea3b..691464d0129f 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -468,20 +468,24 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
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
 
@@ -533,6 +537,8 @@ int ntfs_setattr_size(struct inode *vi, struct iattr *attr)
 	if (!err && stream)
 		ntfs_stream_update_base_time(base_ni);
 
+trace_out:
+	trace_ntfs_setattr_size_exit(ni, err);
 	return err;
 }
 
@@ -1484,11 +1490,16 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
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
@@ -1498,23 +1509,24 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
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
@@ -1567,6 +1579,8 @@ long ntfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	}
 
 	inode_unlock(vi);
+trace_out:
+	trace_ntfs_fallocate_exit(ni, err);
 	return err;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 1dce2c2c05e0..1d1a299936d3 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -222,6 +222,103 @@ TRACE_EVENT(ntfs_cluster_free_run,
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

