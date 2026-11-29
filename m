Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=m1fc3jfZe0F/IBNbKmOcx9XpDUz7raGFckv8xcZmDLNKhxQh7nB6/4wFpWcRAP35VAKU
	 scN/AtQR4jteZdPwXnCP0IVoSCIcDQ1SuArU/IZ6W4yC6GsnLwys3KB9lzehJo3DD6GD/
	 s01fE3VFaYSx0SZ6poSX8IXyUqy5WGrXqXUZrymGoIfC3pbLGIOpcKhbrPq5GIcZRjFK4
	 G7nELKlQ4P72Jx2LqqX9G/g3Ym021Hxyg9VetR2bEA3wKQPTRGonBJVKPML6VE5kvHkA5
	 hBiNmd8g3u9cgH2AOIcts1dlZchtQn1iwtp7K7odSiDF9GkBfjEfzOAxXM2TqBWP2eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=2wUfCVO0EaB+EP8WMS+U9rN0UW/CvXUkdMy8u0Sn10HLmGvwFVn5dq2fZp1R69/438k/
	 10okJKVS2BId8arqn8QMVoGUUQPxUf1SrcQU3IIjE+iunwWbWVnvv+FlO/5FEvTIDeQja
	 +cfr++JDhjQQ7wK3zp++5B7c9zz92MrRdBRGtrToOedOo4KQdJncqqwD0FD/x7q4v/nP3
	 u+qnPxuDoAfRP8TUh+/SePYNYpGqj1Qbedlyap8ZD0uZZThJSugo3TBWSz08stvC1Y2JH
	 7xegvRKlBEoAwkWvvqbUbSPL+OXZsY8YsSeG+TncRfxITGlSlw1px2JrmaYPU7OpTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqGFsE0F;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91A2606A688
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91A2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqGFsE0F
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso71415455e9.0
        for <ntfs@lists.linux.dev>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=HqGFsE0FIS/fnoRyxj021ZDM61ZanHBzZNgvMW3UrB94foJOKuqpwGsPLPLeGZNXo6
         179i35GWE6q9/kr/yEiUCXYSLCvMxT14gwraRvnH50RgNv2tvFxP1D2tR5DNDBwOXuqW
         faQOEZKbuMfDA/fKbTTzXMiJbkErvnjagEZwqlRo4MzcO7uZYpM4e/+ih9cdDnVOqx9P
         VPp8f7RuYiQ5vLebuaMD/F//eqTHl3dXdl6KtWqYQIdMiIiH/6aZzvuUSjVDXouCMC+L
         hrTpH99nyWxVbRjX1sV14O2UyrWffpvPX9kLm67ywf8rPLRpILiyhYFszyMSStIke6MD
         YjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=1gz8K6RqahVqBPa7VHwbqczsclDUuGIKSdFYFeaLvBPupn6HlDBHV+ck2Rj1v2nqBk
         13yC7lChwCGPltfpaTCY8YNsq59dgiXPEjmCyIirhwASY+KxgG5TQ5OC0GGn+FZNO+5M
         2RjbeIREZzb4vmFojt+CE++xfnsd3PAyjCknBj1IcKWLL3pLTmnvJRJxn1nP9qtPQUqh
         YLtr1vNFPD9NrODVUs0TPgOXgIMUT4jnGO0L11OIw1y/Ar380sIcV2zDr996FMi8QSjr
         2W/gHlJ+YTMWxIbfeXVUCkXsGPy6pGkSvT+XK4CIrt+Y10ywqsLzMOpqvG70YXDGLeed
         8FBA==
X-Forwarded-Encrypted: i=1; AL+hErF7FuPnRx0VNOawH0Z6HXKolUHcKpWiN7xtsh5ne0d3lLahdYhYPAZsJvjrHPOCAs5gvmLE@lists.linux.dev
X-Gm-Message-State: APuU4Z/O+GbUOiPA/9zwdzhuogWEWV74zKkuhS6t/BwvDfzDs3bhB276
	noGDLPILLlFm4eyn9szySe7mXnUvsmT7hWj1VrJq/n0h2mo+gF7VhvuU
X-Gm-Gg: AZFdTZeI1Hp27r5k2okAMf7wM6zP6GAtieznti/tsqYylF4/bflF6pUKe9bUSJEjabN
	FDzaoOU9E/672JQSzdryspy05PB2avKUenaU53RDQZ2dXEftqPiEgMnKnzuCyxfAA9sooWOWP/4
	fQCaQ8StGOLviO96ju4ToETBs6IsfZt8JSmDSS0Icj4wQL5Y42MBoWNm7UFLIs5WA6ib0R8h1bd
	npFoPh0G7bUmhPxJGvyZ/icY8CjkNbRBYeICGmIhcImaAgppH/DNc91ae05zkjJEih1nDvi1dhc
	Y30ob4CSTtfKQci4BZM/ynaQU2d6l26v8K3SLcZOfPrQTOH/kmHsZGblfx3bA7G2sAmw/V+kLyn
	N7xJbpuL+QVmZUIypHX+tVwaz76W+mP6a8Qy2CaK9q/2bL3U4RsfRxmqzahayluiu5DBa04+TRc
	a6dKnrfYkgdeq+12EY+FFc41XztOxbEt2WSRMWiLRmlyhggiqJgMM5jY2Xeh/OCMkYRsGq8/5DD
	omADgbBzIWvYqCKpy1RwwccRUHMTuaZwKYE/U2BlpdhQgBnHJkj+R69ia1vmz+Nmv+Tqeqx53qJ
	L1AekQHSp0ppJrA2USD8Rsjr/4H8MmMa0rWBXrPIPsHa2A==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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
2.56.0

