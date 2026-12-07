Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687558;
	b=2gJHhpolFeHXFVQu9/Fjm4UwhsQrSVBZgY0Tr1bBCkGeON91U23odWrkpslR8oJ83t1c
	 Bi4EouCcsfymZxyEGH812HVx7bsviI/4soCZlUs9aRdTm0TY1pUNDiX1AyXW2Mky03q3V
	 0Zp+zMsoNqed53w4cWhDA87amO7abnyKSumZemi8IdrIu0oFhWmG1Vq5mxiPjA2+98GW+
	 tg4+05FxsenRZfJ+S+r3uhPtotBATOTr892sBNDCi0fz1+qyBytit2iMaoafrdKiAH7bd
	 TsXdELlHeGS0J7NPrjCE98Xl/53InzwDo2h+8Tg/NYUaTdeKhKJyp+tBnoVGdjEXnRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PgdEAR1ciGovVGFFvIFJAGv96KZ1EOoAmEpgbpeSZz4=;
	b=jMhhhqhcWSJLGkgEwVGWCPsmRAhdwfRfQw/HVmtU8gb+dY9r6BpLzuCXTtaAbxa+99K3
	 JC6AuBI0cbbmazzfpHuKohRmjcZOL9u48YDMPSrOUmV8PcH1s0e/JrPrzFpDweFttkIcQ
	 PBUth+Q2hwbVqxA9+9P33hslRaun9jF9NTzAoayTvMl4uqYYJYGPW52yRoPHtWqcZnsv2
	 YGhOxP33b+KdT1NK5/DQYJbenWpgDInK3i0mcrAK4xY1/irBw5Q75RyUzTaNwMeTvOp8a
	 JpA74sMiztaJNPt/p24O6+/Y9c3qQAVjhz8YzNNVdk8XVbqH6689fkzYPQ4nQWeuOGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7TjV6p4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CC360718CF
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 23:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CC360718CF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7TjV6p4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3608169f8f.2
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 15:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687556; x=1797292356; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgdEAR1ciGovVGFFvIFJAGv96KZ1EOoAmEpgbpeSZz4=;
        b=l7TjV6p4qYVFKsl+QRFlxqulTSSZCQlLpP9dnd1L8vLGqBj9YWTNVotaKSUNwUxvPs
         SBaD79OtNsf/tIbYZZMe53JNPsXyX1kWidzNPn8grL42xyUKe+MoU7+U8a0rG2kvLKiu
         kTGn+dvvQ+i09nM4B2wAh2Dyg/TYdC+ko3udEqMpZfYMbzfR/CHswupBRudK5hUmMrk9
         qP+abi4+dkLHBZZVXdJS/1zMGFvQQQeinWrBSKBVV4qnWTKpWTIobBjRSo86nlBLTeQS
         j8wmKOhS6eE16J6bAMmJAz2vUZUfRIeIzzNH2WSD6oiGie7XcLqsPyPvU9+bgNsOYn47
         ak9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687556; x=1797292356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgdEAR1ciGovVGFFvIFJAGv96KZ1EOoAmEpgbpeSZz4=;
        b=HfA77Gtm74a51B6987DskmIrXgySeXPxYu5JQNsG84v/D0Fn7iuYK09V8UdrlosqV4
         XymsqElganY585hqhZSzCGdU1/8exdGcDz2ziT9WlVwJrbo14DcOGeZg/inkCSMoNWXO
         LGjtyFHNwiJ8IilnKGn88AA8Ci1vznYIs9HrFHPO58QhUBib3KE6mXgVhJyH32BiWC38
         BiUu0hynD10I7Yi9h46s16d5uFRexh4DLtX+GE72L809dEf2WxaogVWkD8Hult1PAoYO
         iFtnDnljlrJLPv9+WLUAII076d2Lg/+jUCS4fMSqNF33cnbQ+shSxyNFLMH+LqjdyqBF
         avuQ==
X-Forwarded-Encrypted: i=1; AL+hErEUAS0r4UwOj4v50rWwH1JHvgEWfJ1jGZIc4z1FtKLwm2ZH1xB3QuRZkbqQ/Mvv/qhPFjyI@lists.linux.dev
X-Gm-Message-State: AB4q+uEcQG1b0yxavFB9tJFJ8aRM94yHxoEeI7D0ystzuifHygD6cjpl
	SPk1VC2Np+8c+JxQR2ieIHFpdXC0MZglfg0BtHazSdPOTQFo86xAM/Zs
X-Gm-Gg: AZFdTZcTmWSsL5zWiVPGuVUpL4OOjBVAEqAzY587fw4sFWCHzFriIxryaeelLQeXYQM
	9oxQCdBKson9CPxiDuasfKmI5dVlK7PSkkaqeDRQuuGpvBPuP/QZ5MHUZHZ4+1J0+WEnDli+qlE
	D4jmq1d5uPw41I+tIjj0KmQDJHirhPT8fme/eovRqJGuksibpvaYgPH9p4inv+VInbZh5oFC4su
	E19rMkFy5XWPyg9MYWeIU1/e1c67g56fc+QomwyCLL2aDVSHQPz+hOVt6NhMW9q9cbEy2gD7pXN
	mGT4c4hif8qlTG4peN3pc7L1BQTUEnoOh9bTDHJI/csne/va3W75Kma6h7Vj1+304nHyCQh79/I
	rDuTG3Ss0NLWmO9Dp4r4WjViAH+52lTU6BzUFOvdRRw9jwHBu3CWLxtBlzM8a2S7kYrtiSGWVqJ
	jiSUOaPLLg3Hdi9pX4g/JAr0vc7aYFPROmRYbQ+UnJdzLakoKC3WZmjmtLK6wUD19lrp3njxJ0D
	5DI8NP8V+xw7f2l0MJ1Xr3E78PnZ945ZU3kykpmZM+FOQ0kqYkMY/1zwCN3b3IfYir8ydH23HCv
	3h3J610Exv0CEDSU5Hy2T0Cc
X-Received: by 2002:a05:6000:2881:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4d1eb8cd405mr23158583f8f.46.1796687556343;
        Mon, 07 Dec 2026 15:52:36 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:36 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Tue,  8 Dec 2026 00:52:02 +0100
Message-ID: <20261207235205.2180813-10-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
ntfs sees this as a change on already compressed or encrypted files and
rejects the operation. Fix this by checking for fa->flags_valid.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- remove ",ntfs" from title.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index feb67b464373..a294ee814a2c 100644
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

