Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603689;
	b=SNIYSH8Ou7NzwRJg9np7IZnDHCc8pBYxjnATpZDMYqRxTTWhXu0y8s8KzQCjFQZUWSyr
	 US1WVMkiH33o+wQ++7MCmaqi5SdSaXGYqVwn2WnSZGuVTBaTPb8JAzm7YSH2k4XC1GTBn
	 QOC32/Xg6f6edIAL7oNBoHeC4DQdephFYfIup5W5L/VAz+q8Q55JajxXS05CrlX39r27b
	 HGM93g/Kdgme/EMEnlicEkXJGkObLwnFAY1CyRzPDZTTqJLAD/+EAZTr5ulFt0DnS75Y+
	 zsDha4W4E8OttylCGsfXDuDbmNx+pjd7wRUxBhpO3VMt3vfWIY/R/0p2E5w5kn3pfeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603689;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fo3ms+YQ7f2KRmayF910kleS3aTz+Ofa/V1SxW/ntv0=;
	b=oaNn8oJX4PZp3egof+bKZ7s7g1scBpVg1cP+7aXsYIQsKde257X3VLkOLzK8ZZKQPnQr
	 mGxn4B+Z5MsJRU600ASiqSLXrN6HLqzqbswWfEh9nFYn1y47zH1QqBaww4CjUoDGsjsJ/
	 374ROHvDfa0FQ1HFhJmvzKjXQSgkF/Va8H1oULT78AaUBsjcy5cLT8xQU4UfVxU+xXfgJ
	 +rwONwaO2UyshmzslWhLtvQFDcJ29aMMUbFes91gQ+LGhG+nj8+yi04Y/fuSArL6pKb+H
	 /Ghxx6OJuFuiIdyePIff7jbUOCISWrZRo9CWd/qfGlss+pqj5b8gS1rTPadNoZ1LUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EX3Z7gpA;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4427E606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 14:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4427E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EX3Z7gpA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fo
	3ms+YQ7f2KRmayF910kleS3aTz+Ofa/V1SxW/ntv0=; b=EX3Z7gpAELWxYLT1ht
	dBnpQy99EKtfF0jDlJ5YG4xkOawJAIEvvx5iBbrCeMKlm2O47L7sIZ8feV9FyHGd
	6wRiOQ3LBW//nJIFQQgGSF6v2+/u4gghz3HYlGzipNpyZq2EQgFuE4a8iib84087
	CS0/zZTgdxoMY7A/Jl/XHdrX4=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnTzZaQSVrc3+qQg--.18898S2;
	Fri, 18 Dec 2026 22:21:15 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Forest Huang <foresthhys@163.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: strip directory set-id bits from named streams
Date: Fri, 18 Dec 2026 22:21:14 +0800
Message-ID: <20261218142114.154851-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wDnTzZaQSVrc3+qQg--.18898S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF18Kry3Jr1rXryUXF18Krg_yoWrGFWfpr
	n7C3yfKwsavFyUJa1kta4YgFyxuw1xJ3y3Krs7ua1xArn5XF1YgFWI9r1xJFW8trZ8Zay0
	qa1UZ39rur4UXrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uo89_UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8RuKkWslQVtEugAA3b

ntfs: strip directory set-id bits from named streams

A named stream inode is synthesized from its base inode by
replacing S_IFMT but retaining the rest of the mode.  Set-ID bits
on a directory therefore become active set-user-ID or set-group-ID
bits on the regular stream inode.  Writing the stream through the
directory ioctl does not strip those bits, and executing the stream
can assume the directory owner or group.

Sanitize directory-inert set-ID bits before exposing the stream as
a regular file, and keep refresh and getattr paths consistent with
the same mode conversion.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: an unprivileged user executed streams with euid 0 or egid 1001.
- Patched: stream execution retained the caller's euid and egid.

Reproducer and logs:
https://gist.github.com/ForestHYS/bef1f74e5fd3bdcbc8d6acc7550577e1

The patch was prepared with assistance from DeepSeek.

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 6a9f488e2..2c0c2e8b8 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1398,11 +1398,12 @@ static int ntfs_read_locked_attr_inode(struct inode *base_vi, struct inode *vi)
 	vi->i_generation = ni->seq_no = base_ni->seq_no;
 
 	/* Named data streams are regular files throughout initialization. */
-	vi->i_mode = base_vi->i_mode & ~S_IFMT;
 	if (ni->type == AT_DATA && ni->name_len) {
-		vi->i_mode |= S_IFREG;
+		vi->i_mode = ntfs_stream_mode_from_base(base_vi->i_mode);
 		vi->i_flags = base_vi->i_flags;
-	}
+	} else {
+		vi->i_mode = base_vi->i_mode & ~S_IFMT;
+	}
 
 	m = map_mft_record(base_ni);
 	if (IS_ERR(m)) {
diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 70c589207..42f09e2ce 100644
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
diff --git a/fs/ntfs/stream.h b/fs/ntfs/stream.h
index 76b6c9cca..fb28036e4 100644
--- a/fs/ntfs/stream.h
+++ b/fs/ntfs/stream.h
@@ -14,6 +14,22 @@ struct ntfs_stream_path {
 	unsigned int stream_len;
 };
 
+/*
+ * Compute the VFS mode of a named-stream inode from its base inode mode.
+ *
+ * Named streams are regular files, but directory-inert set-ID bits on a
+ * non-regular base must not become active regular-file privilege bits. Only a
+ * regular-file base can contribute regular-file set-ID semantics.
+ */
+static inline umode_t ntfs_stream_mode_from_base(umode_t base_mode)
+{
+	umode_t mode = (base_mode & ~S_IFMT) | S_IFREG;
+
+	if (!S_ISREG(base_mode))
+		mode &= ~(S_ISUID | S_ISGID);
+	return mode;
+}
+
 int ntfs_check_bad_windows_name(struct ntfs_volume *vol,
 		const __le16 *name, unsigned int name_len);
 int ntfs_check_stream_name(const __le16 *name, unsigned int name_len);

