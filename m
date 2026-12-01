Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113803;
	b=SO1j0FkH9iB42dGfIJybROr++UX+qoskfHGpsx6EkVsYyiR1sHCf7kfpYOjAAZi3uzWU
	 51/RKrcJhGNeIQgmvlJcJYRlZs+OIh/Evrnn1BxjI0LnjGKk4WiJARohVDxe+8KyYhefY
	 WavzzzGzEcrdDl2BxbN5v0qc2DwxATTpRrv6ouFI9ULEqGzFfG2P3J3+ZkeY5Up4JWNzb
	 xFl7fwgt4ILotnkrxD16994GCZE50Gv4zoKD5/LZvOgMCM3UoCmhz1i/YIMJIiYi2hE1L
	 66v/BWu3epRFcMdHpSRA0s//HET2QlPgfqUDwOS1+UxT8sz9wUWtw6iNuTIThlMjTDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113803;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1UOVnomCPQ19DL39ZDOqLE2fY1UDSTaqcKlAB4Cbz1Q=;
	b=dWcanQuh7IJZWwcNz9YuBDotzKhew23FYAsq9M1zJD2MAeFPIVnZv+3TAHIbvwez1T/9
	 qGyXvpQpkqqNc0mzvratuZRdRLVUgI3vlc6LqxPtnP/yOMhLxKh9gvbP1cykOOv6Y+pvL
	 GSVtATUe6Bqwg9o5HdWVHJXUuqe6WgcwAbu1YwErObWJY9ql/zOeNnveuuAaNkl3lhmvc
	 RTftVbeswOfmGnhPPkkpIMrDBY0EogQeteQJ963PA+9Gw95kiqQ2WTMz6+u5WWyJXjgS3
	 WgHYxTCE1xCN9XzmEt+ihsqFwzrqx63T/9T/FXqmPxioz/rMHzguP6y2LBzxox3mGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GbqF1ic0;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35520606A329
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35520606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GbqF1ic0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1U
	OVnomCPQ19DL39ZDOqLE2fY1UDSTaqcKlAB4Cbz1Q=; b=GbqF1ic0c92SoXIf5x
	54IpPKh+QVf3DuOoCp4WMvwoQ/jY2batf3sQjCwDLtqc/zS/NVHdA+fW4kIkNxDb
	c5w9NNLZRPZy1OhlO3xwBYU3XFTnUOY0KVWsRzhopGBc/W05h8eX4gTduwnoujgN
	QZruTOBezYQUpJ4UaY/5uLYus=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3j4ZyhQ5ryIYoLQ--.27921S3;
	Tue, 01 Dec 2026 16:29:40 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 17/18] ntfs: trace extended attribute get and set results
Date: Tue,  1 Dec 2026 16:27:23 +0800
Message-Id: <20261201082724.1167008-18-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3j4ZyhQ5ryIYoLQ--.27921S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3Wr1rWF4UJFyfJr17KrWrGrg_yoW7Zr1kpF
	97CFy5Gw43Jrnrtr92gw1qq3W5ZrW8Gryjkr17K3Z3Crs2qw1Utw1YyF9Y9F9YyrZ2v34r
	KFs09w4Yka1UZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMtCzOUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RTcdGsOhXSO8QAA3+

From: Dandan Wu <wudandan@kylinos.cn>

Trace EA get/set results to diagnose missing attributes, size limits
and metadata failures. Record names, sizes, flags and removal state,
without copying values. Get returns a byte count or negative errno;
set returns zero or negative errno.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/ea.c         | 60 ++++++++++++++++++++++++++++++--------------
 fs/ntfs/ntfs_trace.h | 37 +++++++++++++++++++++++++++
 2 files changed, 78 insertions(+), 19 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 08a053be3e30..d6196c3fd270 100644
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
+	trace_ntfs_ea_get(ni, name, name_len, size, 0, false, err);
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
index ccc150c6b512..13c8f3220ff1 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1598,6 +1598,43 @@ DEFINE_EVENT(ntfs_stream_validate_class, name, \
 
 DEFINE_NTFS_STREAM_VALIDATE_EVENT(ntfs_stream_validate);
 
+DECLARE_EVENT_CLASS(ntfs_ea_class,
+	TP_PROTO(struct ntfs_inode *ni, const char *name, size_t name_len,
+		 size_t size, int flags, bool remove, int ret),
+	TP_ARGS(ni, name, name_len, size, flags, remove, ret),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__string_len(name, name, min_t(size_t, name_len, U8_MAX))
+		__field(size_t, size)
+		__field(int, flags)
+		__field(bool, remove)
+		__field(int, ret)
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
+#define DEFINE_NTFS_EA_EVENT(event) \
+DEFINE_EVENT(ntfs_ea_class, event, \
+	TP_PROTO(struct ntfs_inode *ni, const char *name, size_t name_len, \
+		 size_t size, int flags, bool remove, int ret), \
+	TP_ARGS(ni, name, name_len, size, flags, remove, ret))
+
+DEFINE_NTFS_EA_EVENT(ntfs_ea_get);
+DEFINE_NTFS_EA_EVENT(ntfs_ea_set);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

