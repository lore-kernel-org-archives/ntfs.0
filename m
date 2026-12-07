Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687544;
	b=lO62ONbJmzH8Oc0TyOg455HVnKwIYUIwiFbDPMYPQmNQ936Su/6iaEPnm3ME2C6zgY0E
	 N2nRkIsvp7HMOZJM/l8tzez4gPK8GC4PrjCaieADEqG1fFyu1s5fqJcuJbieCVkJkfL0G
	 REXG0OU5NtQDNl/q5ZEXsUN95eJDqkOMNVXcTdoxbpitdg0+m16BNHHAPyrZZFAjfw9m3
	 uZ12OTqTG4wCaNxbFznQhdcTrM5WqXhhw5KiFIRcbJwUlfEgggYqC3hyBfw/1PUdqqOzD
	 rRvN7QyeePUTp1F8O/ekI5IdquJFidoufPcdbaEIf7ewkx/+DoVWRH40MAT431gEgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=d8zXtcgypxourO0/MoTj3okUZu4pzurgZSOChSInKDNJZvxdn9ik2yTtx+s/En+bx/y8
	 HmPAeG86ZhXw7idU2qUXGrS70kiSK3oIobDFWK+3Xa69x5FIywzQ0UAVwyY+SXqqSnJEM
	 8FWA8VMVjchCDNXus6C2YHC8Eqi3QyebNQrRW+ST8E+6bqQ/93dbUY5m1D650SvYKeabE
	 BIVxMuzgxaL/y7Gv2WgYZUHVvpCv+7Y1b+ajb319qW1wasdFMjlf8GzbtyhF6YXJ3Y9rr
	 g0ZwHG66naP5RF+AqKme7PBTNbXmu/c8U23hhAYCbGq2EMM1Jb/amlSdMle/n+chXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWouYYxg;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F5A606A69C
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F5A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWouYYxg
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso24840535e9.0
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=eWouYYxghk2kWqCpiFl1fqi5MuZ11pWJJT+4swiqi0K5LIe0JfgyNIrGsCfD8AbEsG
         dyBqs++X9A7JRyJ6Jd2lhE4VVlPN8R5edmAXjOVeqYKX3i7njBGRTY4yL1WETJBKRd+q
         OLp4oMa3g5s0aTYnBNKRwZ4/A1I+CvMusbFe9+DgSz2kyR5Ou43b94NmirzH455Hbgpx
         2locpSLzZU24SDKeGujg2ETpgHj5TbOU/DSiNjbBGtefkfBbrqMOKplkXU0AcM+p0VtD
         Na2iOVPcI21SoNDzbv1y+PCIRShMHxEC5apJZVmpIyakeu/oTrpgkjFkFREx/PosqKuh
         LkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=QyuO4i9EW69kB4vEq1XtrLAdnPoyhphwJQESscpg0rHsPbSR82d1y8GuomLRQ4zJOO
         MfJgMsn9yyF4EdEHpoeZRiLSWBBQ/TYsgicr2UsCeVAddf0XZ7+ZbxxJhhQhML3+0h1w
         W0A4NQuQ9L249vcEWof9jLKfhX7CJkhh1mCs/SuoSU7ofzDQRwK8NpRbECr2hc36CPq+
         y72yoZV3P7hQ6MkacXEuo3NwhSPNx4xyph7fhkEsICZc/J20gPvOx/9c+sRK/JKTaR4G
         DfiM8bzT+xJLplpV8/4JEtIve033J1iM5SVPKsE4oqr5HgLSGEWBFFuIDPicccEoSWWe
         //hg==
X-Forwarded-Encrypted: i=1; AL+hErENM1Lhpnu3zlxT6VkOEhJZDw5hN4IQFhkHdLbxEycXVEsQ8agY73oW/MwKUUCPk1yYcvd8@lists.linux.dev
X-Gm-Message-State: APuU4Z/6bDf1rBHPaP1am+WDBmKIXgrh1eSZJ2ICOdzKAtYSraA4/qGz
	/lInkXUtjhyDlvRKLLOD5qBkkopTuozSVw3GKdP2Fb0qYfVXvnC2PdsM
X-Gm-Gg: AZFdTZeYZtHCnJQm0GbC7T9zcD7mJxnKNdkmqFmCs0kRzIH5K8My1YG7/Ya9RkNQZ03
	cOS+tsiHYU9qd5Nr8AF3Rph8hFEYxdzmaBeXKy+soR4NUsrvV9DQ3gvxCp3sBnZnGeBWS3kRKZc
	ArUjUFi8Mq9oNiOvqbNXk8VcvchCu0MU4J4yavabGNCKNOwphUiTY1MRrN3w4DoJHmtc73QNYcP
	o3V/rv68qVuJSHkbvNxN2ZyGnTg5nkV3sFykQYpkoyUrhy8DzegOxd9tGIvCuSjMVPVM472cAhe
	kVcE7yFC8OcahjCwQt5nZM8z6k6O3wbRRJNrgYO+AmtSK2KxTxniSKLYOu1X5RgaYyZ+8IgKS67
	30YbSEuFj1GYNJRlHFdgCg9vF27OTs4PJAuEw7XZ/qKLpyRBG6TMBqTw8sKGcsR1AJQUjF6t1F1
	7NDOIBy3NhugTAO3I7jEMsuzjD7WJx8Ah8a1CV4Zc4MQ0eyS+UBriRz4wDDBEzqEtUFZRTMnpWH
	3Ubz8Du4JZsMxxqSu94eYK2qOwlxDgHTwlG6xMOAIg3fxUdHXdK3BgBSwpSks3ITgg4MIvMXegX
	Ked0QTQO66YblUlQExijs6NJ
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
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
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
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

