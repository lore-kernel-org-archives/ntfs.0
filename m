Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113736;
	b=2LIEPrTKuMQNwEJ/2onx6D+NkpVcWZVwl17K5lbQoAFAjBQREZ6D1A/AiNITwjQscOoB
	 YopsZ6tRMg910GRqzEXokplTQVM42yCOmCKEqTPPmd0oJn68nwHwWSSYofuCJqSC1s0b5
	 IMCFtiPktScJ9wfaEpZ3jPJb5D9A5tD1FkpLVuuGXWMIn/tgg0DePBowXaoNERayfMbHM
	 cKEglZzoJCLIiUuJW/hNG1wOuAGOQdAmsfI4mqfYNlw/jqW035KgWv+TAl9IpOq+CVIW5
	 Fb2AwTkXxKcw3C6hLX+2mF3fpoOGvduR9FG+FyHDivc5akPG6Kk5bh148BG4trwmT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113736;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Qq88bDJVmgT0TsZV4ViqHXKlAq8Iuwxj6tdZfoLJBH8=;
	b=XCqo8Qzd1IvP1xacj5BgwXT1E8oR9tzDHeLwyKR3Pj/tbGEyo0YaxXRO+2gQDiBMyXTg
	 Ig/L0kzyurQrLdOQnRgGl75PF/yMUTh07V17mUkYvoWNrX4dbcOzk/Qth6+ckRVCNwe4A
	 Lv9FQ9nvjxXzTh6Y6Hf91a/2LhJKhaW/32FLMg2nXYE3PuybWbNDwXDZcE542u0uF5/D5
	 bG8qg3JVc6JIFhcKYf41PPblQxjwkCbkqJi3vx2xas4l4ehtGywV3k9yJKqv+Hn5GvDot
	 qXTg6AwgMofNnP89XV9kNiKcfYWCl6qsWv5KxnGWfiumj5uK5GfapwYspTdxRmYxT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jR5xXFdA;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A070606A325
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A070606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jR5xXFdA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qq
	88bDJVmgT0TsZV4ViqHXKlAq8Iuwxj6tdZfoLJBH8=; b=jR5xXFdALI5xkjTuUb
	BEBroGgWIci+T9wQE+JcwYZlIuulvQV+pqWUgo5FKxGr4KDc7JQ+Y5fY1oKQaevo
	VWCu03A6Qw7Fx1slRtEIfSgPATnHvvfInTGBcrfsoJWRXT/LTSmM/Fy5P2EDoTd/
	jo3MHXFLuVghFJvs8RBVtcv+g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S2;
	Tue, 01 Dec 2026 16:28:33 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 08/18] ntfs: trace directory and namespace operations
Date: Tue,  1 Dec 2026 16:27:14 +0800
Message-Id: <20261201082724.1167008-9-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF1xtFW3AryDWF4rGF18uFg_yoWfXF1DpF
	4DJa43CwsxJrnFgwsayan0y3yFvFWkurWUJr1UW3sayw1Iqr1UtF47KF1jvr95trWFkw13
	XF4Yq3s8GF45Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piOzsiUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hHLY2sOhTFqdgAA3e

From: Dandan Wu <wudandan@kylinos.cn>

Trace namespace and readdir requests to connect directory operations
to attribute and index activity. Record parent/name pairs for dentry
operations, both sides and flags for rename, the directory cookie for
readdir, and the parent inode and mode for tmpfile. These events report
requests rather than successful operations.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/dir.c        |   2 +
 fs/ntfs/namei.c      |  11 ++++
 fs/ntfs/ntfs_trace.h | 127 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 140 insertions(+)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 2ff90852bccc..576c79c5e1bc 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -17,6 +17,7 @@
 #include "reparse.h"
 
 #include <linux/filelock.h>
+#include "ntfs_trace.h"
 
 /*
  * The little endian Unicode string $I30 as a global constant.
@@ -762,6 +763,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
 
+	trace_ntfs_readdir(ndir, actor->pos);
 	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
 			ndir->mft_no, actor->pos);
 
diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..76153488e1e8 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -17,6 +17,7 @@
 #include "object_id.h"
 #include "ea.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 static const __le16 aux_name_le[3] = {
 	cpu_to_le16('A'), cpu_to_le16('U'), cpu_to_le16('X')
@@ -194,6 +195,7 @@ static struct dentry *ntfs_lookup(struct inode *dir_ino, struct dentry *dent,
 	int uname_len;
 	int stream_path_len;
 
+	trace_ntfs_lookup(dir_ino, dent);
 	ntfs_debug("Looking up %pd in directory inode 0x%llx.",
 			dent, NTFS_I(dir_ino)->mft_no);
 	stream_path_len = ntfs_stream_path_parse(vol, &dent->d_name,
@@ -848,6 +850,7 @@ static int ntfs_create(const struct mnt_idmap *idmap, struct inode *dir,
 	__le16 *uname, *base_name = NULL, *stream_name = NULL;
 	int uname_len, stream_len, path_result, err;
 
+	trace_ntfs_create(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
@@ -908,6 +911,7 @@ static int ntfs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 	struct inode *inode;
 	int err;
 
+	trace_ntfs_tmpfile(NTFS_I(dir), mode);
 	if (NVolShutdown(vol))
 		return -EIO;
 
@@ -1233,6 +1237,7 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 	__le16 *uname = NULL;
 	int uname_len;
 
+	trace_ntfs_unlink(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
@@ -1281,6 +1286,7 @@ static struct dentry *ntfs_mkdir(const struct mnt_idmap *idmap, struct inode *di
 	__le16 *uname;
 	int uname_len;
 
+	trace_ntfs_mkdir(dir, dentry);
 	if (NVolShutdown(vol))
 		return ERR_PTR(-EIO);
 
@@ -1326,6 +1332,7 @@ static int ntfs_rmdir(struct inode *dir, struct dentry *dentry)
 	__le16 *uname = NULL;
 	int uname_len;
 
+	trace_ntfs_rmdir(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
@@ -1513,6 +1520,7 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	struct ntfs_inode *old_dir_ni = NTFS_I(old_dir), *new_dir_ni = NTFS_I(new_dir);
 	bool new_dir_first = false;
 
+	trace_ntfs_rename(old_dir, old_dentry, new_dir, new_dentry, flags);
 	if (NVolShutdown(old_dir_ni->vol))
 		return -EIO;
 
@@ -1673,6 +1681,7 @@ static int ntfs_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 	int usrc_len;
 	int symlen = strlen(symname);
 
+	trace_ntfs_symlink(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
@@ -1722,6 +1731,7 @@ static int ntfs_mknod(const struct mnt_idmap *idmap, struct inode *dir,
 	__le16 *uname = NULL;
 	int uname_len;
 
+	trace_ntfs_mknod(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
@@ -1779,6 +1789,7 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 	struct ntfs_inode *ni = NTFS_I(vi), *dir_ni = NTFS_I(dir);
 	struct timespec64 ctime;
 
+	trace_ntfs_link(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 44a7ae85da11..50d9e33bf9b5 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -737,6 +737,133 @@ DEFINE_NTFS_MFT_IO_EVENT(ntfs_mft_write_end_io);
 DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_mft_writepages_enter);
 DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_mft_writepages_exit);
 
+DECLARE_EVENT_CLASS(ntfs_name_class,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, parent)
+		__string(name, dentry->d_name.name)
+	),
+	TP_fast_assign(
+		__entry->dev = dir->i_sb->s_dev;
+		__entry->parent = NTFS_I(dir)->mft_no;
+		__assign_str(name);
+	),
+	TP_printk("dev %d:%d parent 0x%llx name %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->parent,
+		  __get_str(name))
+);
+
+#define DEFINE_NTFS_NAME_EVENT(name) \
+DEFINE_EVENT(ntfs_name_class, name, \
+	TP_PROTO(struct inode *dir, const struct dentry *dentry), \
+	TP_ARGS(dir, dentry))
+
+DEFINE_NTFS_NAME_EVENT(ntfs_lookup);
+DEFINE_NTFS_NAME_EVENT(ntfs_create);
+DEFINE_NTFS_NAME_EVENT(ntfs_mkdir);
+DEFINE_NTFS_NAME_EVENT(ntfs_unlink);
+DEFINE_NTFS_NAME_EVENT(ntfs_rmdir);
+DEFINE_NTFS_NAME_EVENT(ntfs_link);
+DEFINE_NTFS_NAME_EVENT(ntfs_symlink);
+DEFINE_NTFS_NAME_EVENT(ntfs_mknod);
+
+TRACE_EVENT(ntfs_rename,
+	TP_PROTO(struct inode *old_dir, const struct dentry *old_dentry,
+		 struct inode *new_dir, const struct dentry *new_dentry,
+		 unsigned int flags),
+	TP_ARGS(old_dir, old_dentry, new_dir, new_dentry, flags),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, old_parent)
+		__field(u64, new_parent)
+		__string(old_name, old_dentry->d_name.name)
+		__string(new_name, new_dentry->d_name.name)
+		__field(unsigned int, flags)
+	),
+	TP_fast_assign(
+		__entry->dev = old_dir->i_sb->s_dev;
+		__entry->old_parent = NTFS_I(old_dir)->mft_no;
+		__entry->new_parent = NTFS_I(new_dir)->mft_no;
+		__assign_str(old_name);
+		__assign_str(new_name);
+		__entry->flags = flags;
+	),
+	TP_printk("dev %d:%d old_parent 0x%llx old_name %s new_parent 0x%llx new_name %s flags 0x%x",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->old_parent,
+		  __get_str(old_name), __entry->new_parent, __get_str(new_name),
+		  __entry->flags)
+);
+
+DECLARE_EVENT_CLASS(ntfs_readdir_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos),
+	TP_ARGS(ni, pos),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->pos = pos;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos)
+);
+
+#define DEFINE_NTFS_READDIR_EVENT(name) \
+DEFINE_EVENT(ntfs_readdir_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos), \
+	TP_ARGS(ni, pos))
+
+DEFINE_NTFS_READDIR_EVENT(ntfs_readdir);
+
+DECLARE_EVENT_CLASS(ntfs_tmpfile_class,
+	TP_PROTO(struct ntfs_inode *ni, umode_t mode),
+	TP_ARGS(ni, mode),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(umode_t, mode)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->mode = mode;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s mode 0%o",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->mode)
+);
+
+#define DEFINE_NTFS_TMPFILE_EVENT(name) \
+DEFINE_EVENT(ntfs_tmpfile_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, umode_t mode), \
+	TP_ARGS(ni, mode))
+
+DEFINE_NTFS_TMPFILE_EVENT(ntfs_tmpfile);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

