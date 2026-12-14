Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226664;
	b=EJcf5V46kNERZNeCSp0sbNcEdZcOA9q5ba+V4KJn8MAF3ocZXkHTe5Xlg5Qh1TPWZ7jw
	 UlE6n/qA7EMHNRu9w5tCjcjlEOKzJgQhQR/usARWBAGVG7iGPIpSOpTwjDdHi0Ae+SMol
	 CxU4R8CikFhM7QYsHDqVz6eEn5pLomgFI2mbPNytCxCcc5zyRePK/GBMBXheYgB72p0L0
	 shwp041IaRu1wpWH0VnkpGMcJKJsGHrIn8MztjuSzFVXu25TKp92KwCTp/ToEqoz9YZur
	 aBjFf6SNSIsO7Z7wP8rD9d7Ae6IHFkkj0U9i4P/z9afxFnAB6jRTmlyRxpvDT2smKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226664;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=tTXSK7/COd87VucoLzojxHT6d5NbIP/qmqXU4hpR8pk=;
	b=FYNErfbBSVnbVw5nu5rM1VVnfS/VTW0SZMZ1DX4dJ4g6XlAsCihRoNXjZPX0ESD+zf9x
	 0zI8d1RoGbQY4pnfjOuZEfoc7tGoPLIvj7Oghk81L8ZAhS46gusQKtRMmZZp4dlVVbegl
	 ckTZjUcNfIApwXkmKKX4BvA/9eFZX9OdslD2f+EqGL1xe1dqXNUzspJyX44Aal45V5vvp
	 64z/sikJpOqCMiFoeZHIE6X/6jvezly2kvnAAI9trWJqkP0OPY0FLr8C0XtqeMUK9nxI3
	 2KCt2pKKmlqOtzmjB4Sie8mcsOG3EjVMrkSBXb2xrnQcvvMlXKGkhGhdhNPEwnIUxOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SZqUDagy;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D30606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SZqUDagy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tT
	XSK7/COd87VucoLzojxHT6d5NbIP/qmqXU4hpR8pk=; b=SZqUDagyyJDO+J+EH1
	cv/I/SEC1EdRLII8n41mU+ZMOQE1B9Nv5B52xnGB+4TiTyF66/YGTFDc4FDaQ1qL
	XJ/+yLuF8GxnM9VvY5OFYBK/NDqTq3uKAr8W8FvXZ2HUyz74xbXb5Q4G+VFvtZpk
	j+6TG5wEQ4bdO5wQPb5fX5ej0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9iNgB9ro2RNOQ--.64028S8;
	Mon, 14 Dec 2026 13:37:32 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 06/16] ntfs: trace directory and namespace operations
Date: Mon, 14 Dec 2026 13:37:05 +0800
Message-Id: <20261214053715.1367049-7-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3v9iNgB9ro2RNOQ--.64028S8
X-Coremail-Antispam: 1Uf129KBjvJXoW3Kw13XF1UtF43ZFW8JryfXrb_yoWkXF1xpF
	srAa4fGws3JrnIgwn2yan8Aw1SvFyv9ryUKFyUW34Iyw4Iqw1UtF47tF42vr95trWFkw17
	XF4Yyw15Cw1UXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zKQ6pxUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RzpgWsfgJwpdwAA3r

From: Dandan Wu <wudandan@kylinos.cn>

Record namespace and readdir requests with the directory MFT number
and, where applicable, names. Include both parents and names for rename
and the source inode for hard links.
These events mark requests, including ones that fail inside NTFS.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/dir.c        |   2 +
 fs/ntfs/namei.c      |  11 ++++
 fs/ntfs/ntfs_trace.h | 145 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 158 insertions(+)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 2ff90852bccc..48a0275de80c 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -14,12 +14,13 @@
 #include "mft.h"
 #include "ntfs.h"
 #include "index.h"
 #include "reparse.h"
 
 #include <linux/filelock.h>
+#include "ntfs_trace.h"
 
 /*
  * The little endian Unicode string $I30 as a global constant.
  */
 __le16 I30[5] = { cpu_to_le16('$'), cpu_to_le16('I'),
 		cpu_to_le16('3'),	cpu_to_le16('0'), 0 };
@@ -759,12 +760,13 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	loff_t ie_pos = 2; /* initialize it with dot and dotdot size */
 	struct ntfs_index_ra *nir = NULL;
 	unsigned long index;
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
 
+	trace_ntfs_readdir(ndir, actor);
 	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
 			ndir->mft_no, actor->pos);
 
 	if (file->private_data) {
 		private = file->private_data;
 
diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..0a7991c55e1a 100644
--- a/fs/ntfs/namei.c
+++ b/fs/ntfs/namei.c
@@ -14,12 +14,13 @@
 #include "time.h"
 #include "index.h"
 #include "reparse.h"
 #include "object_id.h"
 #include "ea.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 static const __le16 aux_name_le[3] = {
 	cpu_to_le16('A'), cpu_to_le16('U'), cpu_to_le16('X')
 };
 
 static const __le16 con_name_le[3] = {
@@ -191,12 +192,13 @@ static struct dentry *ntfs_lookup(struct inode *dir_ino, struct dentry *dent,
 	struct ntfs_name *name = NULL;
 	u64 mref;
 	unsigned long dent_ino;
 	int uname_len;
 	int stream_path_len;
 
+	trace_ntfs_lookup(dir_ino, dent);
 	ntfs_debug("Looking up %pd in directory inode 0x%llx.",
 			dent, NTFS_I(dir_ino)->mft_no);
 	stream_path_len = ntfs_stream_path_parse(vol, &dent->d_name,
 			&stream_path);
 	if (stream_path_len < 0)
 		return ERR_PTR(stream_path_len);
@@ -845,12 +847,13 @@ static int ntfs_create(const struct mnt_idmap *idmap, struct inode *dir,
 	struct ntfs_volume *vol = NTFS_SB(dir->i_sb);
 	struct ntfs_inode *ni;
 	struct inode *stream_vi = NULL;
 	__le16 *uname, *base_name = NULL, *stream_name = NULL;
 	int uname_len, stream_len, path_result, err;
 
+	trace_ntfs_create(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	path_result = ntfs_stream_path_names(vol, &dentry->d_name, &base_name,
 			&uname_len, &stream_name, &stream_len);
 	if (path_result) {
@@ -905,12 +908,13 @@ static int ntfs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 {
 	struct ntfs_volume *vol = NTFS_SB(dir->i_sb);
 	struct ntfs_inode *ni;
 	struct inode *inode;
 	int err;
 
+	trace_ntfs_tmpfile(dir, mode);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	err = ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
 	if (err)
 		return err;
@@ -1230,12 +1234,13 @@ static int ntfs_unlink(struct inode *dir, struct dentry *dentry)
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int err = 0;
 	struct ntfs_inode *ni = NTFS_I(vi);
 	__le16 *uname = NULL;
 	int uname_len;
 
+	trace_ntfs_unlink(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	if (ntfs_stream_path_has_colon(vol, &dentry->d_name))
 		return ntfs_unlink_named_stream(dir, dentry);
 	if (NInoAttr(ni))
@@ -1278,12 +1283,13 @@ static struct dentry *ntfs_mkdir(const struct mnt_idmap *idmap, struct inode *di
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int err = 0;
 	struct ntfs_inode *ni;
 	__le16 *uname;
 	int uname_len;
 
+	trace_ntfs_mkdir(dir, dentry);
 	if (NVolShutdown(vol))
 		return ERR_PTR(-EIO);
 
 	err = ntfs_stream_path_check(vol, &dentry->d_name);
 	if (err)
 		return ERR_PTR(err);
@@ -1323,12 +1329,13 @@ static int ntfs_rmdir(struct inode *dir, struct dentry *dentry)
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int err = 0;
 	struct ntfs_inode *ni;
 	__le16 *uname = NULL;
 	int uname_len;
 
+	trace_ntfs_rmdir(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	err = ntfs_stream_path_check(vol, &dentry->d_name);
 	if (err)
 		return err;
@@ -1510,12 +1517,13 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	int old_name_len;
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	struct ntfs_inode *old_ni, *new_ni = NULL;
 	struct ntfs_inode *old_dir_ni = NTFS_I(old_dir), *new_dir_ni = NTFS_I(new_dir);
 	bool new_dir_first = false;
 
+	trace_ntfs_rename(old_dir, old_dentry, new_dir, new_dentry, flags);
 	if (NVolShutdown(old_dir_ni->vol))
 		return -EIO;
 
 	err = ntfs_stream_path_check(vol, &old_dentry->d_name);
 	if (err)
 		return err;
@@ -1670,12 +1678,13 @@ static int ntfs_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 	int err = 0;
 	struct ntfs_inode *ni;
 	__le16 *usrc;
 	int usrc_len;
 	int symlen = strlen(symname);
 
+	trace_ntfs_symlink(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	err = ntfs_stream_path_check(vol, &dentry->d_name);
 	if (err)
 		return err;
@@ -1719,12 +1728,13 @@ static int ntfs_mknod(const struct mnt_idmap *idmap, struct inode *dir,
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int err = 0;
 	struct ntfs_inode *ni;
 	__le16 *uname = NULL;
 	int uname_len;
 
+	trace_ntfs_mknod(dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	err = ntfs_stream_path_check(vol, &dentry->d_name);
 	if (err)
 		return err;
@@ -1776,12 +1786,13 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
 	__le16 *uname = NULL;
 	int uname_len;
 	int err;
 	struct ntfs_inode *ni = NTFS_I(vi), *dir_ni = NTFS_I(dir);
 	struct timespec64 ctime;
 
+	trace_ntfs_link(ni, dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
 	if (NInoAttr(ni))
 		return -EOPNOTSUPP;
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index c9f8270135a3..baddb4a16330 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -543,12 +543,157 @@ TRACE_EVENT(ntfs_mft_write_end_io,
 	),
 	TP_printk("dev %d:%d pos %lld length %zu error %d",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  __entry->pos, __entry->length, __entry->error)
 );
 
+DECLARE_EVENT_CLASS(ntfs_lookup_class,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry),
+	TP_STRUCT__entry(
+		__field(u64, parent)
+		__field(dev_t, dev)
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
+DEFINE_EVENT(ntfs_lookup_class, ntfs_lookup,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+DEFINE_EVENT(ntfs_lookup_class, ntfs_create,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+DEFINE_EVENT(ntfs_lookup_class, ntfs_mkdir,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+DEFINE_EVENT(ntfs_lookup_class, ntfs_unlink,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+DEFINE_EVENT(ntfs_lookup_class, ntfs_rmdir,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+DEFINE_EVENT(ntfs_lookup_class, ntfs_symlink,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+DEFINE_EVENT(ntfs_lookup_class, ntfs_mknod,
+	TP_PROTO(struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(dir, dentry)
+);
+
+TRACE_EVENT(ntfs_link,
+	TP_PROTO(struct ntfs_inode *ni, struct inode *dir, const struct dentry *dentry),
+	TP_ARGS(ni, dir, dentry),
+	TP_STRUCT__entry(
+		__field(u64, parent)
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__string(name, dentry->d_name.name)
+	),
+	TP_fast_assign(
+		__entry->dev = dir->i_sb->s_dev;
+		__entry->parent = NTFS_I(dir)->mft_no;
+		__entry->ino = ni->mft_no;
+		__assign_str(name);
+	),
+	TP_printk("dev %d:%d parent 0x%llx ino 0x%llx name %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->parent,
+		  __entry->ino, __get_str(name))
+);
+
+TRACE_EVENT(ntfs_rename,
+	TP_PROTO(struct inode *old_dir, const struct dentry *old_dentry,
+		 struct inode *new_dir, const struct dentry *new_dentry,
+		 unsigned int flags),
+	TP_ARGS(old_dir, old_dentry, new_dir, new_dentry, flags),
+	TP_STRUCT__entry(
+		__field(u64, old_parent)
+		__field(u64, new_parent)
+		__field(dev_t, dev)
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
+TRACE_EVENT(ntfs_readdir,
+	TP_PROTO(struct ntfs_inode *ni, const struct dir_context *ctx),
+	TP_ARGS(ni, ctx),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, pos)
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
+		__entry->pos = ctx->pos;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos)
+);
+
+TRACE_EVENT(ntfs_tmpfile,
+	TP_PROTO(struct inode *dir, umode_t mode),
+	TP_ARGS(dir, mode),
+	TP_STRUCT__entry(
+		__field(u64, parent)
+		__field(dev_t, dev)
+		__field(umode_t, mode)
+	),
+	TP_fast_assign(
+		__entry->parent = NTFS_I(dir)->mft_no;
+		__entry->dev = dir->i_sb->s_dev;
+		__entry->mode = mode;
+	),
+	TP_printk("dev %d:%d parent 0x%llx mode 0%o",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->parent, __entry->mode)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

