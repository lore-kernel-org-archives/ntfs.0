Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751986;
	b=zNcA/BS573SBHyPp7CeyphCvbgL446OCFWOMOlSN19clti4kuowqxIKOStbbEdUUWaXF
	 /mFBzZnfHcefvkJsK0yOdHbW+NAmGhCf9OfxgfSk6aZHE2QU2DeYU2HVxg/dHJ0IK+taq
	 jkwO4MMjqjHVDQJuGt6AdA/6kOCYOp7bbHnEGCbkaLIhL9/Yg40877EmB04UdKewQE2kJ
	 YZOYU4326pPPnjhOkfm6lPKMj3C8ZVdAzJLCUljkhEHOxkAmkImYRsiLWKtUZsZpAAsqd
	 szVeQyLF+7aYlahj9m4F0Nabe2pLEv8yPHYnZW/N4EOS7beQWvaBbEWhhBk+d7Mi3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ho795B/Fr6cW0gg+smfILrDBu/5AXXv7tW7267R2HMc=;
	b=QDLE3MtUh8+AqPA5dS/R+ohnk8Qv1POl/T0p8qqWTplvbfesx2W3+Goy1oglJLSOnOSV
	 s/VSULNMkbrWNqDRC+75lPv1LKiazHey1/g1qnFO91+lZ5fdNCNJdquxf9pfAH31w8FvQ
	 zp2iA6ubswIOOua0PQvY68fqtyVVo1vkEiugTsTVA+Z6edTV6GcPAIqrI2ekAAV2gnCBR
	 pgfxdGGRGYOZjlWiYzX5sRsfeq0fdBX3Vt2ZCCV3NZ+K4YpdwHIO1H14NYtn6UV69n3jE
	 OkOPGUa45ifOhQnsfDCPZFHJDIf0f08ISzZ8S4/9XGDbi8NDk+jM3zKqo+aR9jPxFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkZeD6ba;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F1E606A692
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 17:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F1E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkZeD6ba
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso73310f8f.1
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 09:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751984; x=1797356784; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ho795B/Fr6cW0gg+smfILrDBu/5AXXv7tW7267R2HMc=;
        b=fkZeD6baVuET5U6xPUx15FlLXje8Y2C63FMnKhBSvS6dwPxGlAjT9lN68ic0g+yj3Z
         VSClMbTplPlE66jBiv3dwnC5x+Z73l9z9gI0jtX55mT6idCm9gXizuky7nyzadv9D2n8
         V8h5wRfF46xjZRrKqeTWAr/WHEQPWftqw9oI3DU+IbPRSVpdtwszi+1rjyGRC+Ukjtjc
         0o1kIMnNBfMzoVbB5AN5TsuFeAma3EthJxS+f3vylUzjRjjGM0p72Z2v6oT7rEDVpMv2
         BHxsqsCtxc5sjeAi1QOjMyyKTMHBEPDB8RRlLjbUwrgiP7m8h7NDs5J2vxegXM1OV9vj
         FVvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751984; x=1797356784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ho795B/Fr6cW0gg+smfILrDBu/5AXXv7tW7267R2HMc=;
        b=Un5GoHlyJK2drNu5RZnByNWSsb8YjBj/HFBw09oT90TFru1IOLJefpN0F2ol1Q/FQa
         X6QsF6lITp945osrFwLfF6JQ2atMPwkSSWfPmVuEg7moiQ0OwpxeX8DGWNDlels+QnfY
         UfufJW8zrV6q4LGapMalWJR+oE80LeSPcLIsZuGGzoGScWWWBdDVDC6cW4xYB7ICNaCW
         qEtqRq9WyTBefF8alScp0K/RcQttutOOw1lP0wZEOqQ9fYtJG6jXlJfrJVnyn79kkpTL
         EEL1D8sslcvh2Jy5X+8YFDEFOqzB/z0VBxaiy7RfYnO/SJ5o1Cc8Ruz6KPK4vvkSdAMK
         hvsA==
X-Forwarded-Encrypted: i=1; AL+hErEgc1SvjobXaCMWBeqj6/ObNxNE7QdiVTKdZdpYA9yrEtNVWKkWkwk9GzSDgsgymeEyaRUv@lists.linux.dev
X-Gm-Message-State: AB4q+uFVTnj7f10Vcp5Wjg2xOhKw5CnsnfK/QcuAcGktG14zAIwPFdwF
	P4pzLqN+Gx9GZQpGxybIB9ViMQAElXrPEea/JWv46oQ5YLC8gtWJlEV+
X-Gm-Gg: AZFdTZcT9jYNdKLyoaYdUbvaNG/E9bZ8cPPvks8+VsVLLlH5A+AoiWRZwwskdTQLIH6
	DOid0EX7XlBYb+Y2qzGWxyMzFGcaP5YskDZMANEUwa0euhN9AX0UbXqaHYaaZa69863o8n6iKR1
	sjfNCsawmMf60NI6xo54nkQcRFDSOXK3Vgdz0G3OGylO7wK0t8G10i64y3ojdvnEhF7A5mzy91C
	GD2VGTnRMeMmUaR0yQKtwGOjIKyqMMw3dFO1ceBgvg64W5DC0U51gEpPqd+07aIuORNQwbTumlt
	1LAK9WY65oFDU6jpMwbn90nkiAX193TiYvgET9daGu7CoWNTTnLF1qIuIlmiHqb9pcMb4NKAgyB
	nNYerB2YbANoo22BJvd2LpKoAfz0TknhO0NCNZTzwddbbTkf7Zg9p3oZBzv6FuE5LvXyDoNPYcu
	eu4F0U3sLxztwGRSlidXXxdNxIvC4lT2dXPgKg2LFTwnE6TPLmxPoBNkU3VqovY31Z4eRzBbtkP
	I/ix2UO44xvjqd/vynf3BlydwjGyHpU2WRwvHiT3nJZ3s6O7LacVCNf899WyEsowk4TBdnHxjQV
	6ESY61HvIAD5IlyMHzXjwVpd
X-Received: by 2002:adf:ed44:0:b0:498:88f:14c8 with SMTP id ffacd0b85a97d-4e045d5d700mr166166f8f.9.1796751983808;
        Tue, 08 Dec 2026 09:46:23 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:23 -0800 (PST)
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
Subject: [PATCH v7 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Tue,  8 Dec 2026 18:45:54 +0100
Message-ID: <20261208174557.468649-10-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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
index 1ae4cf0bdea8..12a7fff252c7 100644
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

