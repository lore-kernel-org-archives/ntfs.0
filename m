Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827206;
	b=QtGmXoIrngeNgZ5fF+kXSHtRXMf9t3J4Xp+z9qSRZiBlj+cZtnSFSsFOR7rWNOjgiaxG
	 TUim0/xwmgu06cfsF27p8fZ/TJNM+wZH+C1Xd/j6o6y6tcfwONPiyhfIyg+JJkkF8qBD/
	 99sCvm555SCAKQZB830hPIm2pvUUdz5cYrVK7YZWXqk5JTRDXc6pxnkEPL/QvTGMMuCVO
	 h9Z4wkEPA8CXHB/KMth7PWkFytsWAc7ocUVzZriXWIIzWGi1lMXYLQc49JAs2bZTKWiym
	 cYC4OgXuYtTjOZ9e7LRJiaefiLF+LM+hMmfPzuY/N3CFe1zHcKR7NrKJ+lyaQ0QigQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=waM/3AbRcr5P5OmHoBvWMRImmCaIVsZ9gNcjobtSeDF6ThERTosXfXEH/5AD28YuMV3A
	 E5vWJP4OA4LpswM16HyZgynvCY+XQFjaVe6s4HfAy2OOFwjqyu0gj6tcdcHUVVVqAu1H1
	 vJu09jkiA4K8lyy1bLiXpV3KP0mJXKT8UsK3jk7OpFwuEHDcjnB/MgMSptzYya8mPXVaN
	 Mu4A2v+huwUKixmURTAA3n2mTjlNzqdm9CQM3j3jPfSu4dcbL1StrlMDWUXRemBl7/W3U
	 9i7cikTvhmKEpiwEIfVRDB95R/Nt4g+jwg5ySGHNpN06K4m9pR4qkPOfZ8DPRfq72JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTkBWmti;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7911606A682
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7911606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTkBWmti
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso19149345e9.0
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=nTkBWmtix1LSx5JsgnUVgow3EfKlHTxBfFeHPXLcV8UubSkenM5IQc7Bxiw1TAfqhr
         KmDx8B9MuW7kSOzD8uCremjWiO5Aa3c8sRSAmixe+BFvDz2Pu9it9xmp7GZH3ggZA3bS
         Ht9QMS2J4xU44tBdfo4FDd6DshHU8/D1wh8BR2V5jqhvovB8RKAfZhhh3gKqvgZfAcIK
         pAsel9pH+pKk7wSJphKYnzqkZ1FgCB7FKZhmnZSrXAwC/vJc9QT1bTmib/z6hSykFT5F
         Ca58jdVeFaOnLTJnl3a+1R99Np6cbVWlftvJSrC3cP7wLrYplVZy2dJ8ry0ZxvgY1p37
         EAfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=Km7UJrNV6q6oWHOEc49mSEWAWhzQvc+KPbVb/yc+J/v/T7SB8KuOhkXwMZp3bJHcGu
         XDEd6dpGWuXCrHEFysp7ll4G9VmZZ8Nwxqc9/knRPYIJnO52he9IVd1ioJ7LBgW4ciAx
         H82ZwzwJ6gog1L5nkSlg/21DwhprMyxhCANAR5Eq9feNJBRDGJaIIC3db6E/DjpiO55E
         MmXsHxzchwKmPNb6tXoLmBsv2gzeS+WDBYXd3CVIQHM0zHXsrR3WM5m0U3sITNYBtu32
         amx1BjgG6qKfCupRxDJgAhl2fz8czTKj0y3f4Pbi9bOkFAeZGncMsjlIXt7XrAUkjecK
         U5Yg==
X-Forwarded-Encrypted: i=1; AL+hErHFANkzd1K/3xwygvWFJKVQDVtRVAwVVAsZpIk3oMDNFiJFUUkLW4SICySVRWGVubCMtSM2@lists.linux.dev
X-Gm-Message-State: AB4q+uH64+PR+M6ngfIwvZCfG/Kxir4rpkHjdVOUlgcGLkZ+NNsLX0Z2
	cAoGsdX7ldWTPou+juEFc4jMXWMACrIHim9I/lUOZM1W3aS7oBsNxbj+
X-Gm-Gg: AZFdTZdwFGn0Trhs+vs57ZfeEgpAUKuvihD26xJ7o/l981lJbIkI2Re2hKpF220bLTe
	74SUiY9+NJiEAtC3py/d/2TT2EXxJyMg+pb/TDd17M5AIxb/++VZ6hgtgCJnpuEKcwNnAeVq034
	+WYxWssx1uIPEBV8S3L6coLuUcWw2x+iXBw6WMmgay36UBqPZkpVLTLjAykvBg0zUPnmuw+F32s
	1mQxTDfoRJU8x8TdWaFc++V7DTRHKMAKahLL+96HBglvYSNLRyIARkkQhm+309CWhZ5ldiFj1KC
	yzm9PzEcS+aUn38CdkOVwlOkVhFz0kfhOhUYiR7DxdzfJe0IiT+QcTGFPmxm+/XOWqrlYhcv455
	lB9v72nUb+bycBGsLO8oIeiBlWnqgp3Tkmr7/MbpTY6rLLgZ2TkMaQy5p1ZsBcsMjzcccwiem/r
	82Yk122Lk1RN+4L/z7ELxjpZ3taxq/VejNFGf7THfrRKpU8ulWiZzbULGkxw9KnAxVkCHoel9QF
	58Wm5z7dmYWs/aY+0VDsariZ4Iqwv6F7vjpqm08oZci4xevU4aXfpwnQWvStu2sPoMQ8CAgjVgy
	yEn8j/q44ZYH+hZRO/Os7K3Z
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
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
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

