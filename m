Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783823;
	b=PqX+s/ztBWdaXf0mcuQaWFvf3wj9+0YVE3LNUhHZFxKOwIxKP/8r8HGcz9aqqGZM7+iL
	 2/wEvS/N1J5pNxgwu1Y0fQQzgE00A+7w5VapWn6Wq5EIxzGebM2ugodNOgfStep8DWZHS
	 8Mq5aCd7/egI4zh5u5nJl+vAa8z/a+gOnluHE8mtIC2m/2RUGHnmaTxCNTmDUOzH+RoUh
	 U7xNnFMpZC8/5fvc2VY12AB0js3i+qi0uWiNoMwzMdpNkrdGe5xH8ey5zfXawUpjm1XnK
	 5eq0em1Twu+esiwy/qILNRnwLvk0oBEnwFXG8ckDQXLYZh7rc4edJ8XDPMhUXeSDu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783823;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=IUwQxid+x4oL6rF+OkarpS/77536n9oJ2jIrAqI4xEM=;
	b=I3zg5B7GNwEKAGTd1buXumt+Pqi/2XDZWLw0uug0g4LMOER0O05DdrBepGZ/Okru421H
	 iodIck3uS0hwnf67CGDoBIoTc85JKQln122+0BlJeBZ+kSq15dne0jwjvuEjLog9OyEtM
	 jtRd5v3CGgAqnkQ2XVOw13kt7/XieXpgCx/JrW0X7fHcQn8+GP+1pSJEshkrjRpDhgao/
	 03OPcZ06s+jphz2k/hfNbBbxWcztbFk6jhGEGXidT7e8s8SImbdV27+1j8IHKAtCYc/Kq
	 BuePfaeBUXY7tAcGE5Ti+ZeatSnQYgyUqW6VXUxMuxSrkww5JZI/DiHCPDsmS+vT0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WXnEc7db;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94040606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94040606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WXnEc7db
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IU
	wQxid+x4oL6rF+OkarpS/77536n9oJ2jIrAqI4xEM=; b=WXnEc7dbsdWTG5sMj8
	0sw0UUZJq4/qTMfeAXtOFTDTUJLtZMjRVdBXfyUBWINopPaH93YXPpEaJigMhgDL
	N6boVIEVmkpkoVYzNwFBkLZ8qx+GUCCG7+UWU/PmvafV6mZGjtnZpfVzmlK0s7rB
	kjTy4+uPD/MtYQp6a4rzN/McQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S8;
	Wed, 09 Dec 2026 10:36:32 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 06/16] ntfs: trace directory and namespace operations
Date: Wed,  9 Dec 2026 10:36:00 +0800
Message-Id: <20261209023610.1469006-7-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S8
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF13Xr48KF18Zw43Jw45GFg_yoWfWr45pF
	srA3WrG393Jr1agws2yan8Aw4FvFy09rWUtFWUW34Sywsaqr1UtF47tF42vr9YyrWFkw13
	XF4Yvwn8Gw1UXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2a0PUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hC8VGsYvrB6cwAA3m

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
@@ -17,6 +17,7 @@
 #include "reparse.h"
 
 #include <linux/filelock.h>
+#include "ntfs_trace.h"
 
 /*
  * The little endian Unicode string $I30 as a global constant.
@@ -762,6 +763,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
 
+	trace_ntfs_readdir(ndir, actor);
 	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
 			ndir->mft_no, actor->pos);
 
diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
index ca2d3baefcfd..0a7991c55e1a 100644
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
 
+	trace_ntfs_tmpfile(dir, mode);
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
 
+	trace_ntfs_link(ni, dir, dentry);
 	if (NVolShutdown(vol))
 		return -EIO;
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 3a6ad718047f..24a190ad5500 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -575,6 +575,151 @@ TRACE_EVENT(ntfs_mft_write_end_io,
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

