Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783873;
	b=dBOKajByYYxHXy1F++U3mkfdFPZ2yhxWoGPD4HwDB7PABadc1fm07H5T2SdMxlCCJpgv
	 +ID1YMB8XZ3czNThbLsCagW5krPUHlBxZY6/DdyFQSBwgqPKjxZ7wyD2LCZLAcXMHg1p/
	 FeztCULoIkpsvaXheeMarenV+tJ0DGaB5OzIPLhDAVTrGAr4/5fMOlfXQQ+OhMwHTkHHz
	 2rCPXuELmNEXqBoYPIjliuMq+bWtUJ2L8COLgnuxSAz9mZplQnG3LbiLI5zpu5LPaImZ2
	 fm38ORx8o19+KnhB/xXxtDl6YznSooPDAIcrEHDQi17aUcjd2JuW+ziIJ83l0Q5hYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OnhCSGXZs9XTDd4Z6vF+0EUdKrmUgQCMROFuuyARnrc=;
	b=m3DgXCGEBqJOClhoiiMdKljmAyheJ4S6eWwhGK33LKhfOVdHWlnfeMdMq8lm+By/GffG
	 s39kZ50mh1eF/KQEsTpcu95mXEfzMJRl0ryZKKUHFwCt3ZkEZYPYq2qmRqb3jKp5XjDaW
	 FmWDA6bGLSc4TNs/8csNchgQcnQDdKb9F5KSRNJox00ShFnlipEtycWNmG+mlJHmnSQl9
	 nCu6pTMDmDvlAvFYE8LAcD06D5NAyzSMuHBDGwsdFwKVE8i9N8ue+uSttr2eXF83R30+U
	 Ocn0hGU78WnSjN516FXveFopF4p79Br5O3Fiehc0Dr9yIexeqILjQsSGbK1AJK7iygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qU+38pdJ;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F818606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F818606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qU+38pdJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=On
	hCSGXZs9XTDd4Z6vF+0EUdKrmUgQCMROFuuyARnrc=; b=qU+38pdJu9CJ6k2KpG
	wB58sXXWpfwEQkKsb1RmEW8mkDPSGrx4sheIWqpQ3188O/SEJqwK7Ntt5kVM1EJ2
	Q8Z/khEkIFa/U+uotQtsij+tkJOkjy8xax+tIcFxvSYwHBFq/8NulLxWoznIttnk
	Av1lYk40Df5xV7sqY96bIb2Yc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S9;
	Wed, 09 Dec 2026 10:37:42 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 15/16] ntfs: trace extended attribute get and set results
Date: Wed,  9 Dec 2026 10:36:09 +0800
Message-Id: <20261209023610.1469006-16-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr1rCryxZF15ArykuFy5CFg_yoW7tr1UpF
	93AFy5Gw43Jrsrtr92gwn0qw15ZrWxGrWUKry2gF97Cws2qr1UKw1ayF90vF9YyrWvk34r
	KFs0vws0ka1UXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jciSdUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hfNZWsYvveOQAAA3h

From: Dandan Wu <wudandan@kylinos.cn>

Add EA get/set events with names, sizes and return values. Get records
the buffer size; set records the value size, flags and removal state.
EA values are not recorded.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/ea.c         | 60 ++++++++++++++++++++++++++++++--------------
 fs/ntfs/ntfs_trace.h | 51 +++++++++++++++++++++++++++++++++++++
 2 files changed, 92 insertions(+), 19 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 08a053be3e30..1b7eadc50399 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -18,6 +18,7 @@
 #include "index.h"
 #include "dir.h"
 #include "ea.h"
+#include "ntfs_trace.h"
 
 static int ntfs_write_ea(struct ntfs_inode *ni, __le32 type, char *value, s64 ea_off,
 		s64 ea_size, bool need_truncate)
@@ -120,24 +121,31 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 	u16 ea_value_len;
 	struct ea_information *p_ea_info;
 
-	if (!NInoHasEA(ni))
-		return -ENODATA;
+	if (!NInoHasEA(ni)) {
+		err = -ENODATA;
+		goto trace_out;
+	}
 
 	p_ea_info = ntfs_attr_readall(ni, AT_EA_INFORMATION, NULL, 0,
 			&ea_info_size);
-	if (IS_ERR(p_ea_info))
-		return PTR_ERR(p_ea_info);
+	if (IS_ERR(p_ea_info)) {
+		err = PTR_ERR(p_ea_info);
+		goto trace_out;
+	}
 	if (ea_info_size != sizeof(struct ea_information)) {
 		kvfree(p_ea_info);
-		return -EUCLEAN;
+		err = -EUCLEAN;
+		goto trace_out;
 	}
 
 	ea_info_qlen = le32_to_cpu(p_ea_info->ea_query_length);
 	kvfree(p_ea_info);
 
 	ea_buf = ntfs_attr_readall(ni, AT_EA, NULL, 0, &all_ea_size);
-	if (IS_ERR(ea_buf))
-		return PTR_ERR(ea_buf);
+	if (IS_ERR(ea_buf)) {
+		err = PTR_ERR(ea_buf);
+		goto trace_out;
+	}
 
 	if (ea_info_qlen > all_ea_size) {
 		err = -EUCLEAN;
@@ -151,7 +159,8 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 		ea_value_len = le16_to_cpu(p_ea->ea_value_length);
 		if (!buffer) {
 			kvfree(ea_buf);
-			return ea_value_len;
+			err = ea_value_len;
+			goto trace_out;
 		}
 
 		if (ea_value_len > size) {
@@ -162,13 +171,16 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 		memcpy(buffer, &p_ea->ea_name[p_ea->ea_name_length + 1],
 				ea_value_len);
 		kvfree(ea_buf);
-		return ea_value_len;
+		err = ea_value_len;
+		goto trace_out;
 	}
 
 	if (err == -ENOENT)
 		err = -ENODATA;
 free_ea_buf:
 	kvfree(ea_buf);
+trace_out:
+	trace_ntfs_ea_get(ni, name, name_len, size, err);
 	return err;
 }
 
@@ -240,27 +252,35 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 	int err, info_err, ea_err, packed = 0, needed = 0;
 	bool exists, remove = !value;
 
-	if (name_len > U8_MAX)
-		return -ENAMETOOLONG;
-	if (val_size > U16_MAX)
-		return -E2BIG;
+	if (name_len > U8_MAX) {
+		err = -ENAMETOOLONG;
+		goto trace_out;
+	}
+	if (val_size > U16_MAX) {
+		err = -E2BIG;
+		goto trace_out;
+	}
 
 	err = ntfs_ea_attr_lookup(ni, AT_EA_INFORMATION);
 	if (err && err != -ENOENT)
-		return err;
+		goto trace_out;
 	exists = !err;
 	err = ntfs_ea_attr_lookup(ni, AT_EA);
 	if (err && err != -ENOENT)
-		return err;
+		goto trace_out;
 	/* Do not silently discard an orphaned attribute. */
-	if (exists != !err)
-		return -EUCLEAN;
+	if (exists != !err) {
+		err = -EUCLEAN;
+		goto trace_out;
+	}
 
 	if (exists) {
 		old_info = ntfs_attr_readall(ni, AT_EA_INFORMATION, NULL, 0,
 					     &info_size);
-		if (IS_ERR(old_info))
-			return PTR_ERR(old_info);
+		if (IS_ERR(old_info)) {
+			err = PTR_ERR(old_info);
+			goto trace_out;
+		}
 		if (info_size != sizeof(*old_info)) {
 			err = -EUCLEAN;
 			goto out;
@@ -388,6 +408,8 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 	kvfree(ea);
 	kvfree(old_ea);
 	kvfree(old_info);
+trace_out:
+	trace_ntfs_ea_set(ni, name, name_len, val_size, flags, remove, err);
 	return err;
 }
 /*
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 912b15022ce2..406b3ea34ec8 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1464,6 +1464,57 @@ DEFINE_EVENT(ntfs_stream_create_class, ntfs_stream_remove,
 	TP_ARGS(ni, name, name_len)
 );
 
+TRACE_EVENT(ntfs_ea_get,
+	TP_PROTO(struct ntfs_inode *ni, const char *name, size_t name_len,
+		 size_t size, int ret),
+	TP_ARGS(ni, name, name_len, size, ret),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(size_t, size)
+		__field(dev_t, dev)
+		__string_len(name, name, min_t(size_t, name_len, U8_MAX))
+		__field(int, ret)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__assign_str(name);
+		__entry->size = size;
+		__entry->ret = ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s size %zu ret %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __get_str(name), __entry->size, __entry->ret)
+);
+
+TRACE_EVENT(ntfs_ea_set,
+	TP_PROTO(struct ntfs_inode *ni, const char *name, size_t name_len,
+		 size_t size, int flags, bool remove, int ret),
+	TP_ARGS(ni, name, name_len, size, flags, remove, ret),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(size_t, size)
+		__field(dev_t, dev)
+		__string_len(name, name, min_t(size_t, name_len, U8_MAX))
+		__field(int, flags)
+		__field(int, ret)
+		__field(bool, remove)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__assign_str(name);
+		__entry->size = size;
+		__entry->flags = flags;
+		__entry->remove = remove;
+		__entry->ret = ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s size %zu flags 0x%x remove %d ret %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __get_str(name), __entry->size, __entry->flags,
+		  __entry->remove, __entry->ret)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

