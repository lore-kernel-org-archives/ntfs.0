Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480696;
	b=uV8YY54/Dv7qPlDJxRsHSeSgVQqm764m1HumWi20eYQsBpS6BxWVEbWs9WxWeI2xyrcs
	 eoNR9dt8OH4dvH/JJlDT0V9mJxUAy4xRYZg4HCSsx43TxnOicj8c9fB9oE5Bm9b2sR0QS
	 ED4H3QPFW/jXswS/jTh6km0Y47/O4MfmBHYr5puwEHS2/llma5fOoBwX+AU+iQaEB4T3h
	 Y+gF+s4YhrF+jc1Tm5xzGQlboUbr34lKnJmUQ5NDqk4QtsEbd0dMuMTmAoSwaAyqfQ6v0
	 SRXn5krmSZopl+J5fS2Kff1SYQMOzIL4z/yCCcaNNmRJD2TT6IZR5/YZu8T7QauxTDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
	b=PScPO1Flpp4gBUU7RdSAKEQ/q2tZAPq3yZtku3t4atTXnFEJcmPiHfoOu3U85ajEOTaM
	 UOOdRlOTAQ/7VuECZc4YM1YbQOX1Nx62dWjZ2pHyaylhQhz22a6LHske+0fz8/jkD75EU
	 EPMJQik5/P07bW6AI6a9+xvw0piGJKUPP/0bwDDW1d9xCn6olZd4C+k1qaJ+t+UxY54UD
	 RYO47WTx/oA680WCNKPiTHQ1gmVmkmIL0ayOxcJICkYinB1CE3JzPg2A1rkoEl/8IwIu7
	 YyDuAmzwmB3iLWnWNmugpUz+R/EDmeXKapg09GvYUeujdWqB8R8az8CQvNzrEeUZp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl+8hxy7;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BC5606A6BA
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 14:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BC5606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bl+8hxy7
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1587940f8f.3
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 06:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480695; x=1797085495; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
        b=bl+8hxy7B4g04G2BFBvu2ne2muGZildJPZ9SEmzIfa5iWgczIXu6KcXiUbk44br2ur
         hBCk9EW6ykhvR5h3RcMgNz/oTxH3TGvZfp2LuVOEpjt3kMIEFUnt+v61NwashRnIxtcS
         sq86VMk2F0/Q/vNfIcp7nyQXmUYQIyKv7p5RWGT19//lml8RPrF8WpgL7iDycPvdFClO
         HGPg0uXCTIObzjB6/HEEdyAm7vkm9qOIK4jpdWRhIs5Xx9RF1gpFErIaOsk6X9I/AJWD
         Bwq46OOJfSsgye3Y7EgxNsCvcF3limF34DfLmAmCom+XzrNE1fxAMOrkn+8FKCD1TzAf
         AszQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480695; x=1797085495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fDJnUkG7FvdmRzIT/slXXJNfhxARKcayWNK2CqOC9jE=;
        b=bFfBakJLBErdt9pk4ykBw+DnqCGEfSduY6pk14vDbBHITMJFTuAY3m6OwevohOiwKs
         Hvxdxv1rirjbtMVKas7hTEfdeoeRyp5EdLrF8I+9WlCMfBG868YFOjP3m0etTJoMgQ4T
         iPtdNK796fL0Kiwu66z99bBlmulaSeA3oj8p2Qw6U4P6eazGzICjTxRVGNkdSvG5H1zp
         BU/mTaSpR8Bj0vW8ErljD/z+hGw+94TUXqvGAYOB9CD4crYzSzGwxH+c6eowm06MLQQT
         ZzP28N6YNiDdnl79lfPU/6Jkg99vu99/3DaROI3CBy5XnktwcyC1VM/v3jOttxS/JOlU
         t8iQ==
X-Forwarded-Encrypted: i=1; AL+hErF9TUrWzqwzQq/i+w3KkKWxf7Bm3v2qpIAFlQLAN/MBziyfORkbYS/xIGOj1YtEq964grTt@lists.linux.dev
X-Gm-Message-State: AB4q+uFJyOte+T6aGIOAgW31RPaKiloNIjK7O7uGvtLa0Fz6SujFXil/
	V3yjOaqZpdhJmw2QA/OKzwKyPhRuOQlUe6Fjt5O9RWQE7kG+/YXeMTey
X-Gm-Gg: AZFdTZdnYYC8qeZAtsxDpXav4OCeIdJ8pMvzlddemH7+nYghQgyRN0kec9ixepfuGEv
	H4aDabvD2+hTf7nr0q8znv7e4KPu2bXQB9pEDbN4GilnpX2HcZ8myLGJP2KPoXF/CQz0qbyqUtL
	UP8Nq+QBHGFAb32Hd1dt8HbliHISnVzXDq4dyKzwTB18C21p9OQfqF43mixIyL2BoBjeHPkQhOq
	X3UzZnJDMyDdpXJCkf+y5HuOcfmMdDKbfn4hi95mcuS3MZNgGRzQ9yty8oKEidrii24Mg9t9fFt
	qULYcOniXPv4y3b8aRjbqk4SeYUTINGtDgQxDiHdzoxWJ2Ol2fIhUc9HTk7f3XLR74/0bpMPd0g
	4TkS1OivXOxU/kY+Mc+IxKBqKhIR2ohNlQSE3x3e4Za7rVHOoXvx5bxNFjnhA1SmFVaHGbORT5y
	bP8nRUUDMUq/aDp5lKIiQCyqSsgujNusaOy9302zUkCHT2Wiv20WtMIGWVJmyEhbhC82qd2Qs57
	cg+tFSbnppHQjE+sIH3QmZ2W6bWcgQ4nJIszV+tCgM4hqKrVV7vcGEe9bFCUTHrwKxwTtSlMSrQ
	/+vkuh6RquwSWXLJnoKI/Z2E
X-Received: by 2002:a05:6000:98b:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4d382e474c2mr7658636f8f.39.1796480694594;
        Sat, 05 Dec 2026 06:24:54 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:54 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor out set_preserve()
Date: Sat,  5 Dec 2026 15:24:02 +0100
Message-ID: <20261205142411.164484-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

Move FILE_ATTR_SIZE_* constants from the user-facing
include/uapi/linux/fs.h to the internal include/linux/fileattr.h.

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 26 +++++++++++++++++---------
 include/linux/fileattr.h |  4 ++++
 include/uapi/linux/fs.h  |  3 ---
 3 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..77e2f1bc22ad 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 79371aa93a61..d9e89e171f3e 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -3,6 +3,10 @@
 #ifndef _LINUX_FILEATTR_H
 #define _LINUX_FILEATTR_H
 
+/* Version UAPI's struct file_attr based on size */
+#define FILE_ATTR_SIZE_VER0 24
+#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
+
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index a13c7b32a1bd..f77e2b929f6d 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -240,9 +240,6 @@ struct file_attr {
 	__u32 fa_cowextsize;	/* CoW extsize field value (get/set) */
 };
 
-#define FILE_ATTR_SIZE_VER0 24
-#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
-
 /*
  * Flags for the fsx_xflags field
  */
-- 
2.56.1.dirty

