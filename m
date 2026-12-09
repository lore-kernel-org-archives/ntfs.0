Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827219;
	b=TNFX6iW1nHrkmOtODwNIwZQ/XcDjoLf4TyCU+MrMkz3rMKkJrTI2Y9sSccrckTgfaQqm
	 W0ZuI+7/MAL56YqJKaXRIgBhUm3dnjvxBq3dCXv2TMWjH66Ss2uLVDKD2IrsEUPKrNXQh
	 e6+rJVp3Q+9PtfCpRUX15vCt/F2xwDm4mJygWSuXBi5rGD5yLTbO4nGvX2YuhAtLpaEdE
	 CJmMd2JM/V9FnnU5Ue/5uRKPjKRTpyWIaqliYSfVfpnI1pFl74g7KFrlXOplDFc+qmtWV
	 TBTCmEiJV6ylz6AC8aWIs0nzWwbCLAgfGkic2VJW2984lUrQQO/LprWrCVbhKdUIn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
	b=Ln/axENhzbexADtCEpJUlZ/in+TxkMw9BlqGXeDBeEAU3AaEy0F+fz5FPdW300CJzeFa
	 y7+IjZ2/HN5C5tBbOsQb6O6HNl19VoLp9mFh9HUFBYO/9hgXg7BSmV+VoztnTW1KheEFz
	 LsDx6Xlm/SxIX3kms8hv82C3ASKXRyH/xFp/XWjBzdsV1WDozKTM80RxiPO/6b6bkotS7
	 7Ak8j7ngAXnKSOUzmwtM13Al1qyAlTjHsfl8HOaOO50/c5VnpFMzbvXSBH5OGTuiLtYik
	 i4KxShdOFhrVLbSay731hBdOv4vcMQeIHgJBNwc7RW4klhfUDS3zyI6Ut9twIgdHrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+e57J+O;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6776C606F7C9
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 14:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6776C606F7C9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o+e57J+O
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso9345705e9.3
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 06:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827218; x=1797432018; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
        b=o+e57J+Ogc4CiLOwGWhEMduhAw4Yw1BbJT9vvCf9UzHmZ7/5dj4qgIdyMLWkiRTnNu
         bfXABtXsbQvy52n3lGjpvU+RYxO7L+I3hUOssvBJ1sE1jnqsyJ1VDq/GiteHlgINHxTV
         7aQ29cNUGfQAUKGBchTmLA6W/4++9l90s9GXzsCbPr8fVA8s2eBuaJ/AwPGpdN0qiMBL
         zIRvO1au6NjsDfrbbGd6QpAWbosp7l6wGPrJbdw21hxEUqUz+tSh7GqoULg7VsozkoM7
         X0l8duUh4/0bkEcQ/5qBZLCkmjBUi33TDTyyAMKx6nH/PCRUk8HjlUW1Dq7I1I+Eq/eK
         YF4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827218; x=1797432018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
        b=2d0zzd5+RsP0NcIjG67mdvwEq9cHvBiJvM1BBDK9msqL4Lc4Kql5rOlp2RQ1OVGBMp
         ass+YgaskBQsGt51eRKg2PaJULYAANla2jybiSUR1Rkr2Fu0AFuAbxPzznzs55W49cQy
         bV6FF8zEAiCz1Pd0by9g8olNCuLOZgeJyMBt+ABgb4m4tjjMdLRUdiMIApqDXXqsNHOb
         XGRUYIiA6Sa4Pd1mJqRUpnFfFj6Ra08c0KPmhWbgIDbu7N+ldVJJtsZJAacBuI3SrxRl
         xb04v9qAW0PmrfqUcCULWFmJJF/VL84w7aWvlpyGQ8aPavdOhw3o7dtDQTLdIrQTP0y2
         phSA==
X-Forwarded-Encrypted: i=1; AL+hErFhNPJn6KCDdPGLHi9bLOIUfl8niB984vgFS1sXGwjqgp0t90gCaQz7ycWfDEBKg1iwFbrn@lists.linux.dev
X-Gm-Message-State: APuU4Z/y93C+sxQW5eLnI74c2YlEMexXG4aZdCAmc0t84nxYoLJmf4l6
	dAcs301wsqjzMJ8ayrVSqyCiEVVYsUt6ga7Kx1bkS7de9e9dru0jiyrR
X-Gm-Gg: AZFdTZd+3nn7EvPks/c3KLIjsb0hisc0klwmX8AFgwRwHZPXPFvhchOgPVbLlt6f3uT
	O2KfXpvrcf7IvuWycCSTBMnghte3Xg48BcVkMhxGhGE9wTrQX3rUc9DedRN0/FgIPzOgCkkX3Gn
	Zxw58v/gSpQ0qqmV+k8aac6YIYLMZMKOcZMXlnMe1kCpYoJVdpH/NvCdZ1PSMpwEjaxhIFi19RK
	begecuygos4acjVNAejBmZ6JbBc2jZfdxnlJWLvdoPndIy39MPRJH8CuA4vo0bRObxKHjXOkOJF
	GX9cocRyTx9HXEFWFbBEshZByih4FdNdtQKCK8eFvhNNH7OdiogUPrXzQWUlDUekkI8q+AKlROv
	PBC6WvGZnx2blRs4tTv6eSqFlA+mMpXfTZiphCHm+3UlmKQpWaazekWZ3vKxDlLFI3nz1Csbiig
	JKT/12arNHHY4kOyds89ob+eZ3iBc9PNrXu2wYEk1e7sNTKF2/zi7wH84EBCiE9ftjgp6co5Ceh
	szD1nHZD4ZQRlGLG2ODSoBXlNetyDPU68i0wBTFvRVrwEhvhxEODIyDw6L3s6mwxQEI/38fc4sI
	7sQz9Z4iPEErD1bPVV7pPPRU
X-Received: by 2002:a05:600c:314a:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc0ed14c47mr54606315e9.7.1796827217764;
        Wed, 09 Dec 2026 06:40:17 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:17 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  9 Dec 2026 15:39:48 +0100
Message-ID: <20261209143951.211723-10-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
encrypted files and rejects the operation. Fix this by checking for
fa->flags_valid. (This doesn't happen with COMPR because it's preserved
by not being in COMMON).

Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- add FS_XFLAG_COMPR to cifs_fileattr_get();
- correct commit message for fa->flags ntfs fix.
- (drop RVB because of these changes)

v6 changes:
- remove ",ntfs" from title.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 fs/smb/client/cifsfs.c   | 4 +++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 5 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a56363299b57..42abed47e1ec 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..7882e256133e 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		readonly |= FS_COMPR_FL;
 	if (NInoEncrypted(ni))
 		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+	if (fa->flags_valid &&
+	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3ff7295908f4..3c3ec5ec198a 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1305,8 +1305,10 @@ int cifs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	u32 attrs;
 
 	/* Report the cached SMB compressed attribute as FS_COMPR_FL. */
-	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED)
+	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED) {
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
 		fa->flags |= FS_COMPR_FL;
+	}
 
 	/*
 	 * FS_CASEFOLD_FL is defined by UAPI as a folder attribute,
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 724a71287b74..3c5727fe45ba 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -11,17 +11,17 @@
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
- * and read-only in another (e.g. CASEFOLD).
+ * and read-only in another (e.g. CASEFOLD, COMPR).
  */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /*
  * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
@@ -29,7 +29,8 @@
  */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.1.dirty

