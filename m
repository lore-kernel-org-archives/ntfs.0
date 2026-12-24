Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095790;
	b=Ilc+HK7Izv+pje4Cvpp2bembxqW+bswlWJXjhtQnOPjKxFAl/HVxDHLC5S4wfmQbv5jQ
	 IziAOMlHIInQo/J0Q5JfPjXEhZ7iSDbEVxfxmQb9Xvq1qwCnF1e9REnFfHy0flBipfa0M
	 LmpPxeqjRj74Q8/OaQKvBm9C0ImTlYqVf54KM2RvL5Wz+98k9CRZapvzejXK0Pynn9JHt
	 LNQ/rARKxw6NUDOjXf0/8CYYOwecvhO43dbgwEKGWZ2chiZTBUuCsdI9GuugccKgLEB2Z
	 9+PNZpHKYlEeOOwTX1wFNxR0nA6lZ/SskhoiZyTbeNR40zAhDNDZtMTFFGf4n+HGSqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095790;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bBMiQqedlXSWKasKcT/upvUe/HMzjEsoJ/DroBN5Xdk=;
	b=yC/3igNaXzX44DJpmtg1ZL2ztZEGbYNA8zW96fKwXRlFIW8Ez7qZgZjosZ8AlfIqIB3n
	 mgNMfg3qxsVF1IB76YIz26VbLSm13/S6avV55/qudH4zKXwl+L28c+cVFcKA4sz1ajND9
	 O6i97hzdru+5GJRIuHD8IEdb0WYKOQc5fJXkYxzTAKqydeNEHwQJ8xQRf58yvjHS3oQ0O
	 musYR3TnEycpkD2lRWqkMY/Se8gdNxj9yJ8HpacznVB3oj3JcfhUY6U2AMRn75bAhLyXy
	 H2NVVuSufgp8ezsCmtpgxk2cn51kFNS3m6egdKb7z8+PQXpPUsHyZPIcVN7h5vsqlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CpRYkaBB;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2EF606A31F
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 07:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CpRYkaBB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=bB
	MiQqedlXSWKasKcT/upvUe/HMzjEsoJ/DroBN5Xdk=; b=CpRYkaBB9YfjzS5SPi
	JdfFLljIHi2ZSPRKqK98r4USBz2t+2/DcHD2hNK6Lx+xiH+HxsEBJLrY5zcSEKIm
	oWiec7sldI7qRzHCHOTcns+AghEHj0f/EeQ/7qW9DRl7+3SOeqvF1OUn698cVXM3
	RrZuEp8jw7Mw2zEPp2SRrLs3Q=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3v56Swyxr7mrBNg--.33618S9;
	Thu, 24 Dec 2026 15:03:00 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 15/16] ntfs: trace extended attribute get and set results
Date: Thu, 24 Dec 2026 15:01:21 +0800
Message-Id: <20261224070122.1439722-16-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224070122.1439722-1-dand_wu@163.com>
References: <20261224070122.1439722-1-dand_wu@163.com>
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
X-CM-TRANSID:PygvCgD3v56Swyxr7mrBNg--.33618S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxKr1rCryxZFyUtr4kCFWDtwb_yoWxZr1DpF
	yxAa45Gw47JrnrKr92qwn0qw15ZrW8GrWUKry2g3s7Cws2qr1UKw1UtFZ09FZYyryvk34r
	KFs09w4Yka1UXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMa0PAUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6gQAl2ssw6TS6QAA3i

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
index c3066941f37c..ca3254ca3c54 100644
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
index 73ed604ca486..54aca61ca485 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1405,12 +1405,66 @@ DEFINE_EVENT(ntfs_stream_create_class, ntfs_stream_create,
 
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

