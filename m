Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131306;
	b=ZsMGCBJbvoAOTzKygLERMROLQPKrciVgXvmwuV3FqMPqVEVj0ilc1xMsvvIjzHhpFO17
	 0uepIyN3BiUm1DdvWSKDHuFnWMOj6/0oWYMrIUhYnsbgG6Rs2ojgupFSkZOgoy8j1mP05
	 8xwrPeVmQbTkvuPSQ+e1xUVGsRBslnfrRCqV/9Hz+WqZb/aHTwGzzc32ZUuPHlyhJvrMG
	 EXWXrL5LR+ujgoqRG6pCdloEBNB6rXXiTSxvjR7L27nmARStAHiIr7739gppWY6tJ4//0
	 hB+Ew6eTtquKgHhM/NMirG16/bhkwZJJqgsoHWxvVwrtgZeqzmgqVVd8rVfu4sSynGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131306;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZPDAKESuKMgvl7MWleJBy1CQKVv4mWnkVmGGBhwm2MA=;
	b=ObD617Aekq7d+u7IcL3dDxKykWb3+peBxltPO1k2y+rCia/9sMpRmokAk7TbR6c8NChL
	 411aO67dmud6SE38sy8DHMLv5Kl/TanVtOCFC+NyOnbSiEYKc89VM/6soZYUyBJI26Doy
	 8LeQ+JWLQcTHeZVo0jbxqhGEJPMr/UCnJw2VqYN9+aAKHAYcIZIWO4COxkm8A3rnfDj7z
	 Ygqo09bfkCxkgqxSmAQxvv8wrjqPmWVv13ongFI2uXo3SryjbmWNCxLqhD4Qbp/p5G2ru
	 SbSdSZ9nRYCet9C3UL9veRz+ac8Gl2R6pynZ0Vvmef2YvF3zOiVk/Qo8I4oTAqZdiww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L4TDJ1YI;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA191606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA191606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L4TDJ1YI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZP
	DAKESuKMgvl7MWleJBy1CQKVv4mWnkVmGGBhwm2MA=; b=L4TDJ1YIuu1H4xP7p/
	+6heCUwrkDRVDyHZ2bf5e/hp2OlMT9qal76Np2UOztvHJ0lhrA6WlhlzdTQ9fWTO
	XJXUnTTSINILrdALmWig1vC+bn97+YM9s8GZ8PzJmOGFeBFzVDFR5i3GLqi+xpvS
	q64GUcdWZPZTtHtys2N8GmEd4=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3P+FcTi1ry94iRA--.21675S2;
	Fri, 25 Dec 2026 00:54:52 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	liubaolin <liubaolin12138@163.com>,
	ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: strip base set-ID bits from named streams
Date: Fri, 25 Dec 2026 00:54:51 +0800
Message-ID: <20261224165451.2659182-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <ee044861-0438-4532-87f5-388d1875ac60@163.com>
References: <20261218142114.154851-1-foresthhys@163.com> <sashiko-outbox-277941@kernel.org> <ee044861-0438-4532-87f5-388d1875ac60@163.com>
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
X-CM-TRANSID:_____wD3P+FcTi1ry94iRA--.21675S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFy7ZryUArWfJr4DJr4ktFb_yoW7CFW7pr
	Z7GFs3KrsayFyxGa1kt340g3Wv9F1xA3y7KrsFga4xAanYqF1SgayS9r1fJFW8trWUWFy0
	qa1UW3y7ur4UXrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jLjjgUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8R3Q12stTl0uKwAA37

ntfs: strip base set-ID bits from named streams

A named stream inode is synthesized from its base inode by replacing
S_IFMT but retaining the rest of the mode.  Directory set-ID bits
therefore become active set-user-ID or set-group-ID bits on the
regular stream inode, and a set-ID regular file exposes the same bits
through its hidden streams.  Executing such a stream can assume the
base owner's or group's credentials.

Derive stream modes without SUID or SGID.  When chmod or chown is
performed through a stream, ignore ATTR_KILL_SUID and ATTR_KILL_SGID
and merge only the permission bits into the base inode while preserving
its set-ID bits under the base inode lock.  Stream metadata operations
can then neither clear nor inject base set-ID bits.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Changes in v2:
- Strip SUID and SGID from stream modes for every base inode type, so
  regular-file bases cannot leak set-ID bits through hidden streams.
- Ignore ATTR_KILL_SUID and ATTR_KILL_SGID on stream setattr, and merge
  only permission bits into the base inode while preserving its set-ID
  bits under the base inode lock.

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, out-of-tree build.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: directory and regular-file streams exposed set-ID bits,
  and stream execution escalated to euid 0 or egid 1001; chmod/chown
  through streams cleared or injected set-ID bits on the base inode.
- Patched: streams exposed no set-ID bits and stream execution retained
  the caller's IDs; chmod/chown through streams preserved the base
  inode's set-ID bits.  The v1 patch failed the review regression
  checks; v2 passed all of them.

Original-bug reproducer and logs:
https://gist.github.com/ForestHYS/5e9e79bc05445afabd6919b9cb723367

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 6a9f488e2..5249b6145 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1398,10 +1398,11 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
 	vi->i_generation = ni->seq_no = base_ni->seq_no;
 
 	/* Named data streams are regular files throughout initialization. */
-	vi->i_mode = base_vi->i_mode & ~S_IFMT;
 	if (ni->type == AT_DATA && ni->name_len) {
-		vi->i_mode |= S_IFREG;
+		vi->i_mode = ntfs_stream_mode_from_base(base_vi->i_mode);
 		vi->i_flags = base_vi->i_flags;
+	} else {
+		vi->i_mode = base_vi->i_mode & ~S_IFMT;
 	}
 
 	m = map_mft_record(base_ni);
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 70c589207..c3752d199 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -74,7 +74,7 @@ void ntfs_stream_inode_refresh(struct inode *vi)
 	base_vi = VFS_I(ni->ext.base_ntfs_ino);
 	vi->i_uid = base_vi->i_uid;
 	vi->i_gid = base_vi->i_gid;
-	vi->i_mode = (base_vi->i_mode & ~S_IFMT) | S_IFREG;
+	vi->i_mode = ntfs_stream_mode_from_base(base_vi->i_mode);
 	vi->i_flags = base_vi->i_flags;
 	inode_set_mtime_to_ts(vi, inode_get_mtime(base_vi));
 	inode_set_ctime_to_ts(vi, inode_get_ctime(base_vi));
@@ -830,7 +830,7 @@ static int ntfs_stream_getattr(const struct mnt_idmap *idmap,
 		stat->attributes |= STATX_ATTR_APPEND;
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 			STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
-	stat->mode = (stat->mode & ~S_IFMT) | S_IFREG;
+	stat->mode = ntfs_stream_mode_from_base(base_vi->i_mode);
 
 	if (request_mask & STATX_DIOALIGN) {
 		unsigned int align =
@@ -859,13 +859,8 @@ static int ntfs_stream_setattr_common(const struct mnt_idmap *idmap,
 	struct iattr base_attr = *attr;
 	int err;
 
-	base_attr.ia_valid &= ~ATTR_FILE;
+	base_attr.ia_valid &= ~(ATTR_FILE | ATTR_KILL_SUID | ATTR_KILL_SGID);
 	base_attr.ia_file = NULL;
-	if (base_attr.ia_valid & (ATTR_KILL_SUID | ATTR_KILL_SGID))
-		base_attr.ia_valid &= ~ATTR_MODE;
-	else if (base_attr.ia_valid & ATTR_MODE)
-		base_attr.ia_mode = (base_attr.ia_mode & ~S_IFMT) |
-				(base_vi->i_mode & S_IFMT);
 
 	if (attr->ia_valid & ATTR_SIZE) {
 		err = inode_permission(idmap, base_vi, MAY_WRITE);
@@ -896,6 +891,12 @@ static int ntfs_stream_setattr_common(const struct mnt_idmap *idmap,
 			inode_unlock(base_vi);
 			goto out;
 		}
+		if (base_attr.ia_valid & ATTR_MODE)
+			base_attr.ia_mode =
+				(base_attr.ia_mode &
+				 ~(S_IFMT | S_ISUID | S_ISGID)) |
+				(base_vi->i_mode &
+				 (S_IFMT | S_ISUID | S_ISGID));
 		if (base_attr.ia_valid)
 			err = notify_change(idmap, base_dentry, &base_attr,
 					NULL);
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 76b6c9cca..31f0755fa 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -14,6 +14,18 @@ struct ntfs_stream_path {
 	unsigned int stream_len;
 };
 
+/*
+ * Compute the VFS mode of a named-stream inode from its base inode mode.
+ *
+ * Named streams are regular files, but never carry the set-ID bits of their
+ * base inode. Set-ID bits are meaningful on the base only and must not become
+ * active regular-file privilege bits on a stream.
+ */
+static inline umode_t ntfs_stream_mode_from_base(umode_t base_mode)
+{
+	return (base_mode & ~(S_IFMT | S_ISUID | S_ISGID)) | S_IFREG;
+}
+
 int ntfs_check_bad_windows_name(struct ntfs_volume *vol,
 		const __le16 *name, unsigned int name_len);
 int ntfs_check_stream_name(const __le16 *name, unsigned int name_len);

