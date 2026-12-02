Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248490;
	b=m0fTtvSL8c0t0eRSum1Jj4evZ9Tv+9nUI5hdzYvu1uV21juu7lkmzhsa755R+8pT1IQp
	 UZd97I2OzJiJ2mlmViYSyf69ISuJwq/378rQF4A1TYif4QV7WsHl478StXOkvkefdWS16
	 5s8XvxReIU2kpBmULc+hNIeebRQczRUN2fHmbmT0LBozS1Vo6o697lU9foH//np1/8M/W
	 Cl7ChVkK2ugL50NdBfVQpOjlyiEQqaM0j211en8lYvziyM+02C7XnedfHRSSvRMNyGaKr
	 BU4xwlEJNZaj4AS/HB24/vBYMAz95LdiyvML0d2pHhffvObLH+N4VlWwwf8twpEiM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
	b=mUQBqT6UGu4Jy0enS/jb7TVVPhJleKNJ1J0ly9lyTCraHK4qZOQysn2/14fe/Bkt4K+3
	 f7NaE/1xDa7nHpaeeu/0gG2Z/SlXefXKQekdBTCAzbz7veiCdFDiK/5cUkXmpXuQ6spNV
	 g8/LQj1821kNyg2w6aqam4D2YcLh6roglh7ihSM0X+J4YgeW802AbbwXZJOq1Mmz/9hY4
	 8k9tMx+hXdZe2i1mhwdFxIOy7HCdbKlJhU/YxHkFj3yTSiVtFmo1q3vcAom3vjwEo1rhJ
	 shzHdGZ6iS3LF+mpwjOQPFJXBTiX2hkfT5IJTyAsu/O0YhIvsFMFn9Y5Xdthm9NsQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF1qgABS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3681260A2611
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 21:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3681260A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tF1qgABS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so7894453f8f.3
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248489; x=1796853289; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=tF1qgABSb7M2TbGi5Hwx1NrThD1vgZ3DLzP5cMlQHeC7RGk7uG0KTdf0IflhRMdoEQ
         7ggVHX/U20/BNo6RrA8v2DDIkomo8VN7XqbLVcQfpku0zlgZPcpo5T3b5vPSKpXp+wDw
         TyQ3pRf3J4fX15mmq5+rUl5UljhfpnxbvUTqRkxus2AQUQFy7F2TAW6ofDa/cnR67k34
         eU83siGSrctEopwFuQfYAWP+J1gQmYY1yc4hvRZGL3Qpq/PxRNSN6DrGYsGrFQ3vjQbv
         7JeyJfDh2C3SNdWaxDryWY224iK7a83ZKi0/MLZ2BKgX/4IwJI9kC0TIDVVIkve8rlw3
         Gfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248489; x=1796853289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=b0V67lw+j8TOG/BywYF9zgh43O6k4bcsICMOn/dYzb2koyxmAggHmneFs2TegGn9Xy
         NDWmscOUB5Rxi8Pa/8QaNwykOJnQMaEcoYeNnPPfHB/VV3kyRMNPM+wxYPbRBcajDRmq
         NKrBwkTY9Cz+GoxwnS5BIUBuJlD6KJ7ZSQuPo2c4E9mWSGx/o6iDr5W+om6iyxiG+uyk
         t5zjQM4dFUBixI/NtjPob18i96zGAdLXkBilOrloikjn2Vs5dIFglkNXmrqT+8SJCN3R
         GAKYjI88PurNU3WMMh5q1PIq437P3iQqHiltxOKkIzK/H8mCgz8TRSeVrTMBHpHqiuYr
         ef6A==
X-Forwarded-Encrypted: i=1; AL+hErFVb/9QUEKWt0g5QNHJ6AIoqhzBZFhc4NCAEK541WcgAbxiel3kDxxXDTzm5Fhi86ZSiOMZ@lists.linux.dev
X-Gm-Message-State: APuU4Z8+7QTYsk9MBN8LKEa4LsTZg3+62Xgan6alS0UYgF1tDwE9st9Z
	DDJQQdOax8bqECgWUHOHZUFl43QLG8Eiek3enlbFskMqWp1T0tXaOsvexEYkLAGs81g=
X-Gm-Gg: AZFdTZdhtwjrGUqTQWg8/MQyC6avYKTx3tNBUpTDloSq278KbU4Aqh8znvAPE3RCG8x
	ugevto7H6ISbluz/iR8QmbSR/Go7lafVpoUPZkahxvshoYOforhnZGNx70QUdoaBEmkqW0J02GJ
	Nrbfo0tNoaYzJh/qAh5J59GcBBnL/qiTmPDfiXv3ZZtpvTSyohPtDQI6vj/xipbCSUHizANGv/Q
	Bl2iql1orhcVKH6XeKVyPSFHK9iG5syYVZHWn8xWeDllLA8obn4dkaJDRcZqWddy8f5swNtb4Sh
	fEjeE8fN2beWZzJT1PRvVc0TUQ3BxfqWhu/X5KQ/vWJaLZxbijLNrhsBr4bY+MXYHGY5A3E0GPF
	Ds5FWicRi/+/AA1GBme45sEIQYmaovwYgKJquj1Zv3pR9BqRqmLVNJ/1XhohiUc2eRfHIfe40UI
	ttFReXZf9FeksPjD7QAAsJE96CxXHyz7Sym/d4ZTijKkf0NAHMLRWTZEb8IBkeKbsXJBez6JYlW
	UCIKYa/EswUsVMDwM0ZdDITrEMVT5xi7TL9lK0If/Blyp9b3yWH+avTAg466z0WIydG/1mn54ac
	+10QXoRyiw5alFV1g7m0WYt9
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr60224358f8f.0.1796248488608;
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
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
Subject: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  2 Dec 2026 22:54:24 +0100
Message-ID: <20261202215427.798262-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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
advertise them too, in preparation for upgrading fs/ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           |  8 ++++++++
 include/linux/fileattr.h | 18 +++++++++++++-----
 include/uapi/linux/fs.h  |  2 ++
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b3e84226f71..5e8979e2bb44 100644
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
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 4db19556981a..898511c04f3f 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -8,21 +8,29 @@
 #define FILE_ATTR_SIZE_VER1 40
 #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD, COMPR).
+ */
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
 
-/* Read-only inode flags */
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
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
2.56.0

