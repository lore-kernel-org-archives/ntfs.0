Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226733;
	b=QquEgd01CAUmWeCgXVjWn1Y8sEDOzZmvR44jYokYuUxrZHD7F2NarJurQtIU0QXURHn3
	 f7xJjhP319Ez+UBufj7LPbDZ0S9IKLKMR7Wygos7ruknQfzZJdA75QlAXNmfGNJykNXDx
	 6wvNI3GPyLYDcvXkwfEWxJtxSAxDPxwRO0eW/sHMefORf2/oYZIfWgu9rzoeJ3mNbJc6P
	 iD5viBZHc3tkgrOdfJiRMEpXsuGiJg1hw3OemaEAMKWYkCxpgDVc5VLiPJiNfxJHq96SC
	 0G80dZuZp4aX2hi8D5l6+A21iEDh6anShzMEj2swbFldY+VArPFTo8+K/D+DdCMoANQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226733;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QoSzLnR97YAAyq9abvHAPAkZINBWda3m7Ck3pNPD7Ec=;
	b=HRYNnOR/6JmLU9BPrrTAk7CIguG2wQ0OTdSK/mzsKXyWR11MsX1bN/kSO8qNRsz66+sP
	 M1P7DgC8IBHe8suh/2QLzm+k2qXRrztLQVV+Bk2dYUDYxYyRpT8+OqVDk8QQfILlm2Ezo
	 oIcAuCEVBmUGblLg9RN+isVuw85ekMSNouKUDXFJt9+4XAFmGg0kZCUFYLk6IOD4AU+U0
	 tfliFUivTZTf+0TJPDTjESJq6VQxY2Uhgy4/JqmaYkIYdvUrwP98EoVJ7A70E0d0I+N/3
	 ZtETemej2hWkgBwuCZ5sd9Px7C8ttp/9YaJed7vHsNWYNI/egyy/2sx22/QnCM1wSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=azTXK03m;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327E2606A327
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=azTXK03m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qo
	SzLnR97YAAyq9abvHAPAkZINBWda3m7Ck3pNPD7Ec=; b=azTXK03mdhXo8uMSE6
	3GyLvqKerGTjvqJnoxYyKS1sEE4XOngGXHMUXJvdVAyUO6gs8ByGxwirEZBZdbWY
	137LbDWFPCPNmhRn9eIEgxy+JZwxyTRyJkyuas0XzqCPXFctbfOFQ+sENGLFOeiL
	pCFRaucNokuTL1UyBXGjiqFDU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnf8fbgB9rYP9BOw--.59679S9;
	Mon, 14 Dec 2026 13:38:42 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 15/16] ntfs: trace extended attribute get and set results
Date: Mon, 14 Dec 2026 13:37:14 +0800
Message-Id: <20261214053715.1367049-16-dand_wu@163.com>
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
X-CM-TRANSID:_____wDnf8fbgB9rYP9BOw--.59679S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr1rCryxZFyUtr4kCFWDtwb_yoWxZr1DpF
	yxAa45Gw47JrnrKr92qw1qq3W5ZrW8GrWUKry2gas7Cws2qr1Utw1UtFZ09FZYyrWvk34r
	KFs09w45Ca1UXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_fHUfUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QL6kmsfgOI3AwAA3h

From: Dandan Wu <wudandan@kylinos.cn>

Add EA get/set events with names, sizes and errors. Get records the buffer
and returned value sizes; set records the value size, flags and removal
state.
EA values are not recorded.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/ea.c         | 60 ++++++++++++++++++++++++++++++--------------
 fs/ntfs/ntfs_trace.h | 54 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 95 insertions(+), 19 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 64c9f81b7c11..9a29f591cfaf 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -15,12 +15,13 @@
 
 #include "layout.h"
 #include "attrib.h"
 #include "index.h"
 #include "dir.h"
 #include "ea.h"
+#include "ntfs_trace.h"
 
 static int ntfs_write_ea(struct ntfs_inode *ni, __le32 type, char *value, s64 ea_off,
 		s64 ea_size, bool need_truncate)
 {
 	struct inode *ea_vi;
 	int err = 0;
@@ -117,30 +118,37 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 	s64 ea_off, ea_size, all_ea_size, ea_info_size;
 	int err;
 	u32 ea_info_qlen;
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
 		goto free_ea_buf;
 	}
 
@@ -148,30 +156,34 @@ static int ntfs_get_ea(struct inode *inode, const char *name, size_t name_len,
 			&ea_size);
 	if (!err) {
 		p_ea = (struct ea_attr *)&ea_buf[ea_off];
 		ea_value_len = le16_to_cpu(p_ea->ea_value_length);
 		if (!buffer) {
 			kvfree(ea_buf);
-			return ea_value_len;
+			err = ea_value_len;
+			goto trace_out;
 		}
 
 		if (ea_value_len > size) {
 			err = -ERANGE;
 			goto free_ea_buf;
 		}
 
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
 
 static inline int ea_packed_size(const struct ea_attr *p_ea)
 {
 	/*
@@ -237,33 +249,41 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 	s64 old_size = 0, info_size, offset = 0, entry_size = 0;
 	u32 size = 0, new_size, next;
 	size_t add_size;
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
 		}
 		old_ea = ntfs_attr_readall(ni, AT_EA, NULL, 0, &old_size);
 		if (IS_ERR(old_ea)) {
@@ -385,12 +405,14 @@ static int ntfs_set_ea(struct inode *inode, const char *name, size_t name_len,
 	else
 		NInoClearHasEA(ni);
 out:
 	kvfree(ea);
 	kvfree(old_ea);
 	kvfree(old_info);
+trace_out:
+	trace_ntfs_ea_set(ni, name, name_len, val_size, flags, remove, err);
 	return err;
 }
 /*
  * Check for the presence of an EA "$LXDEV" (used by WSL)
  * and return its value as a device address
  */
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index c787d9e2bb3d..d522f8c0c4bf 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1445,12 +1445,66 @@ DEFINE_EVENT(ntfs_stream_create_class, ntfs_stream_create,
 
 DEFINE_EVENT(ntfs_stream_create_class, ntfs_stream_remove,
 	TP_PROTO(struct ntfs_inode *ni, const __le16 *name, u32 name_len),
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
+		__field(int, value_size)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__assign_str(name);
+		__entry->size = size;
+		__entry->value_size = ret < 0 ? 0 : ret;
+		__entry->error = ret < 0 ? ret : 0;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s size %zu value_size %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __get_str(name), __entry->size, __entry->value_size,
+		  __entry->error)
+);
+
+TRACE_EVENT(ntfs_ea_set,
+	TP_PROTO(struct ntfs_inode *ni, const char *name, size_t name_len,
+		 size_t size, int flags, bool remove, int error),
+	TP_ARGS(ni, name, name_len, size, flags, remove, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(size_t, size)
+		__field(dev_t, dev)
+		__string_len(name, name, min_t(size_t, name_len, U8_MAX))
+		__field(int, flags)
+		__field(int, error)
+		__field(bool, remove)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__assign_str(name);
+		__entry->size = size;
+		__entry->flags = flags;
+		__entry->remove = remove;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s size %zu flags 0x%x remove %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __get_str(name), __entry->size, __entry->flags,
+		  __entry->remove, __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

