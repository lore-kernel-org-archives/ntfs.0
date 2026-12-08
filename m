Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=KkdN+HtQWrJ4ExiHDIJeHFu4YsYoAEXZ9tXbJuPkfxgJlZTr1N/IquJsR8L70ThlPvAt
	 J28b+WiZhbsdL6RZqVmnG+qIFoykTV6VT1yNo6zpSlCilRGg89UPVz+F2yY33h2uwf2gT
	 YQb+BvqHjGjkQiYoVvIOt/Pz1y2ANvu2pbcPMI1EaLtockG32bVw3LBWoTOlkX2aLCX4l
	 n2acxMx3wtkd37EJYn1CuCVSx/ZFE9hsKkD4dabp5prhFkq9Mr2roo6uiBQ30YuFvt92y
	 NIHjxzsW4m5ofArVIm4n1Q7d2afRJPe44Gu3zGeGokNs3cayQXvdJ7L3LP8o3DVUQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=tLRRedf24IOpmpBmtK+HvLLbGoo51tTE2S2vshK3/HETCrXeg30xW1edSEQI4GjvFbyr
	 WOxObg6CtW4uq/CttXH9foH45tjjnTptRWlkxssmHTjS0JyT7hG9E8io1khbLSFFhEeM0
	 JOIGjScun0jzYcbDjY85Xnd9De1jp0IRidmwXEqB4vsG4AZXtJMILvtAy2VQqVlxqzKOS
	 V/iLBnl+h2F/P6CrIoxquQ7BFRybEa1bTuhF+ca/lmQhNauBXpngJnkIKiw44ViEQ8ogu
	 90OAt0kBpuIsYfi10XF1R8A1D/NMdzj6T32slcGxItNQETRZ6FHvCbrrzXPHrLbJrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAoIcGSe;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E84606A698
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E84606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xAoIcGSe
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso65794f8f.2
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=xAoIcGSeprqYkaSDwklsvqjTcAbBSzqlX82tD9xEPc9r8ulrpfYwTt84cjwUlhL+74
         cER6uZsyyiJjneVC01kj4BVelnDiX1c65bziUIIhZ+5ZOSgAy4XlO7Q6B3iG3zBodAzE
         pSvYPpYcnZzHUn/3fmxqUt9T3Q/H7dlkc9HykR7VfzC5Zphk3Sq/YfAuy7v8ovwWav26
         EBtwVh/xv6TBLqRRW505ba/0BemZYnNBS0z88xxTZHWesbNATUIGyzV7XgfTymOLhZx0
         Qje8JCliXIH7wNyegCTWWh7HBI95Cx+s4j0G3QWkwhBshS5Wnno3Dw1JCy/gv0jXwsTt
         weig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=S70DMIiwYgzfWTSSOdCiY/EWXr0X91oiSQwzihjVcHmGabn4TCCb3BCHeCQATbEygV
         tHPB2LjJ4GfW0nRnFeVTEu1ghXD9uJ1n79gtXmLhjXfZA1G25ELlkTmhyCJJRmpBG+jk
         zM7iDkoofcHngANg5cWmWLgU1nlQ1AtdrIRYiXd/V9OpxABcGxlc8/O+T6pjx6Kz0P9t
         ULVtKvvK+Yz6N4SKU2vnt+5cdjMn7L2oeMagv8fwTbSgnQyCt+orJHPbuJaP2DrBslVt
         yALwQAmvLklvMetup8FFUAQc4P0U7dtYhGNwD5dK5iZ1ibv4OwcdEoFEWRKD9cLf4nx1
         n/jA==
X-Forwarded-Encrypted: i=1; AL+hErH3lWdrLpNcTDsuFdnWGMa8+C5RMqs61z3D59LTHjJALHa9U9XDGTGIWc4FwZbxUqrRojCM@lists.linux.dev
X-Gm-Message-State: AB4q+uFW5TqALWZXfJDQUaqqyYAg8xoF+mMH0y4O680owDnTM/KP9iTI
	QIVjI5Vjo/7r4+3pWZLqZEHwXkmMNIfpVNnh18HDMZY7LlN3qz0GrErL
X-Gm-Gg: AZFdTZcQ8ARxq40N+23Q+6u/rBzTCuJGjdJQYEm+4ANu7Za1R2wmOYMxppXitzTzJaS
	8IX7vgbNdPKRUBP9PUjzgVrTw8jJfqCcHfhwanaKR9yG1fJh2y01NdtH+G6F5LyQwPIG0POJl09
	rfLk2Hu7mfF+VdYM4GnAKe76VLq4JFleK27B3M9XRJVxqxGcVRlbcbNxvVDteVrDW0XO8Lr5dwF
	cG9InHIdfZIl9oY6Zt+NSX77icemMM7RW/ouuKEwV/S3tXoaLRqSirT8DV7fgNMcSIIeiDQ8xjQ
	a8pZI9qEJHFD8TbKNqC0iJRc8m9GW9taR2bkc/L6MXLkUH2iy2SlWgpYsBOVxJbntsPb4smsUSO
	bU1VUymZEUvJfuGMP27u2yRJV6NpoBsG/71FTYhrbBucNxbS6H9gU8nN01MiuJv04a3gEQBC+YV
	NnRzuiHp2523Ghp4EHK6MbawqNw9/XZNDemJdw85wJImZqOa7FHmrYuvL40r0TzhwVfGZvJIzPC
	CEAlkjGlOl858RVZLSVfxQaU3kTMQh3BHyNgxxbuFEwhf/KLHSr+hmgTbMJBugjHuXO4HgEZv1e
	FSus3mLU6covYwZsQuooaBJl
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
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
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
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

