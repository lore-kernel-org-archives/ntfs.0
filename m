Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=MF8dMfaFr4inoWQkEUmORB3R4pDrYzGmf2Bbdd7vw0gu/mXdzN6clYbzsVrQLzzS4n0/
	 fohLEYXqPgkUsmEVryWY+dfNw2X8A1tVru6UfV6GmjJoStGwMR31PD9zD8CqCVS+f7j6q
	 PPVuQF2n8T2MYGXFMR8msmiS2rtRK4Ku0gXoqTbl/HopZMpaSTy39SvgvLXbd2Lkhc983
	 6jUUzfXfgZFtxroRdAVylk9aQO6xotPjjClSjImzFxybnvJT9uFUO5xaRJJftyfO6e4FY
	 V3eJRFRgMpOxuMwbiq38Vta7KkO5q6LedZE0RahiqXe45CTLb6T26kP6A4n7tjFIF+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=godqHvyF3DWeWD66jsLu5N9k+V7jfgO+R+gWVhm5g05WjZ7DtXLDc5g7VUvl3862tx9H
	 2Ll1jfEAOrSyWmHtaqYBbF6PxjuYLYpXQp2koDtX7HO/64orN1N0NCN/WoTtiqESWDipN
	 RV749+nTTAkT2D35+bNYOPyEbiNbM0SP7Ry0VF/JRIh9xhXV8VzRlGVfpRh7WHPdURUUa
	 BO3C1rGW3DkZ3bkZ+WefxKcqpt0v72sXjtmys/+cO1siJ87uExu370XdGDuz4Fj9iPCTP
	 WOfCZzJIVrnHPKXrDPDThYTZRGxM+n7ne7yLyPsSv1FQQZilWUKB0VZ0urXDGDbz8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZ8D1BsO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ECB60A3813
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ECB60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZ8D1BsO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so81276f8f.1
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=SZ8D1BsO9XHkUDyMJ3H4XeYRMhyHYAknWm0pHd9NOdem1g94CLtpalNWxYCy0BGCfq
         i7bO1rhQUU+r0e3kBh4OtCgP8E281nMLSMjQdIEMrsN+QxqsadnDllwkAT8Dzp8pmxhH
         f53o6p9wZAU0lFDqpON+FjZoOeWcfCTSI4Fpx8qy/v/uh0e0huVYlLyi9qP7o/kAV2a/
         VZh/IRYpPNKFHnRB2N1Lg0bQ0JSRj/lB2/7u7TcR8NadpI8fep4+UHW7UMTjTUyhSwk9
         SpgiKAEjs9G8I/gKJgTRxgAYX5i5VQiaBVLLVzzpx0IWh/oswXKEum22mjp66rd21p+l
         BF0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=tRS58bA5jZlHZkS2bk1L5ntbC9KFafy4hlylIzuz/uNwAfwKogMYhAWSnuL5m3BbmM
         7qfeEJft7pSW17vIPp/h4d1K3BjrVQdOweYW/l2hdm0gpFx4Lj5+z2XpeH1LQGiBwVgr
         DAB71t3AnI51nM2NABGtpbvoeKyAw4UI51uRHHBir7kqTibcab4HnsF56OLQK1EU3bKC
         gX/c7gHE1lz08RSl4TYWZJGfFJ2MD5M8O3tQFnWUsZWCRk8973/SvIyZoLYXn/9VwnEb
         vnkrjFW2//+5UZDUE3A8gJSUrNvYGuDTIwEHcugTVFunRbf7tUl8I2EX5PWsNSnIwhL9
         NVHQ==
X-Forwarded-Encrypted: i=1; AL+hErEheZCwqD4ZZvq+GT9/eldVq1dC46F+38vY+yOTy1vbb3cTd2LyY8L62wkjVXZ6RvWGsldX@lists.linux.dev
X-Gm-Message-State: AB4q+uHFsWHa4/+QpsHXQKKhNVU/z+uyYdA2M12iUckTYsM0Fh4kOZ7K
	9AqHPLdDIhnL8fNUZkDdgIIc6r2vSfdeZHIIfSb2kKKPiGFUKOWN85VK
X-Gm-Gg: AZFdTZfus8nibm4qfTIuu2wcHzKaJx0trPN3+5WCzI4QO6i4erXRx07kve+ew0dwdH4
	8FWnOQvWgT6t49WW9kAqhUE/tuN2nIMbLKWkGAmPq9bswKZj15mrcu/y6zpvTcP5yLoncx7kqLY
	iNPRO/GCfwWRok7F4rMLtCBtf3DPRBIn2c33eL+isEfyP+nvQOwxRLQrX7VkvWbW+1VN5IR+zJJ
	6rVhXLUI6+8wtyUdJpXQ0MLpXUtggo380sLinq0p6qgNUmuSZ950KIFv3UHB8wKEc14hom4AAnh
	j0L93pERa1DMcox+un5gssgVNiKe4lc0g8wHLYh6U7bZpQsmTPXWP6XEBQZAt7NZ9N07MHwpR/7
	XcbiGOUnJVdEt3mEwJwa/b/feMG7crEex8mXd3qZAMi7moGnFJNm+wNv6qtZSWbDmBox/jKB1U3
	ZwfgY15QQQgT7AwRyrArQ0l5h4uurmcOQBPrpMeimPBzQHbEo1dwPG2i/kwLQaMFSCMyEHYaV04
	jbK0zISO1BmBXglhO9m2tTjXi5omc30CQl9zCx55Vaprzlg0SrZD+O03OShSX7XxxGILPD/qd+i
	NyTcr1PuzRu1QNZi/gtACg0O
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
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
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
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
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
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
-- 
2.56.1.dirty

