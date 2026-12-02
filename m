Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248492;
	b=c6RRluyQaMNyWAiI0MHaG5Lbk/Kup6KWtc+1dz6C6+eTO6+5KfJj0nvijiimkY0RSyw5
	 vVHTljSBpiu5/Zk67SqUPl8md3tYJY104dBkW2dUPblH0+xwEe5TOVnWzWpcA8G0chwh4
	 QkCmx7QWDkFQMmXymTKvbjg1tufYPHvzObRdhN0dc7FG+WYR+cDuh6SFL39VNDljbFbR1
	 LIdjNExBV8dmBMs2os1YDBFI5S/ta6zIebkF21ySnCoWK+h3hdUmHeARGYEnli13grNdB
	 Isx6N5kkH9UjVWR7eTgqzWyYAGvQlQneWYEqukrORWQs3b1H8HpmHxqjRSvZEoe62Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
	b=cMrqqR6LFjoSo8TvzNYZ1LVQQKBUiGntUtaVaOAoq0JWEJIhSqOK8KYws/sega0uM0xS
	 Ugz6+cNBje2ZaIrAUOcKxSlYZv/TCVGzsFhNaaROh0/3vl5uoTgN5BizcXe4Acpy2n+Ac
	 qnPqOY1Yqwnrrh19F65di4YuQsvQ3ZKLzA6ZPkda58F0C9X7EIereOvhJ1F0XFUttzkTb
	 xbPiaJnMIPeYMuuATtiphFX5nlRN7GvZQ/BJ0F8c/jbVaTgfxLN28ozAOaJE7RWg+u+QZ
	 PVl/Bff4xppL4J0mebNJ2jVQySI3/dRZIZgIzbkz12ZHzf87IQTxLkjIYETyIHjrAVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPdex2XR;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF08606A6B4
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 21:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF08606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPdex2XR
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8686068f8f.2
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 13:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248490; x=1796853290; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
        b=oPdex2XRjaQ5pY3+w3MfU0ySfn7IPke8JC0XUMeK2ZTrffV+2I7JZIM5fEf/rF7Rg2
         8bV9KMJViaLO97S1SMfyZIL00W9GU/6u6Zng21c45SNpOqqQ5Wom8/Ujn2JjveQXeFiE
         8YH641UisDuK8vdvOf7FJXdd7MxbNcEVKEky0enDxXGpKUDU3JRNBpZ2g5TrlZDzkNhS
         TU3fKVpjjODnm09/iw64u0d8LP1tg/LmCSyCMVNV/yeFRTKtYGbgNlUxgVkafJuo/82y
         ok6kifcRGG9Pk+2g/4I1lF7IkpWxBPpSpghcflFT31szXDWRhgRIWhA0sfTdteYYPqCr
         AFPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248490; x=1796853290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
        b=xh7NDyFqnSFayYOVfmBzFxM219Ub9+FZCpqyTldFm4H9K9k1H+ovkG8NmrCTONBMla
         IENakqRrcHgu13B8J7QHX6qhrYBiizpREZHeJPHzjrxEMtwjED15kPMbn+GB9Q98l5M6
         g85OsV0tzMO7Cwe7z+hot8kuOhlJAzvLuzGVqXlH3GTej6pmnGW8A0FX3VgWFgKpzNsY
         RkVtPBhhNSqFx1HlmQmBndhffOfdgIFefhwlxcqr4w2AP1YpPZt4UvMLtN1rwpgy7YAu
         bGhhTlA1B2rhOt1W88ls0FSv41h/2+8IU2kZ6ki4FsAyYrxiKARwxbnQJrpYz6U8LhV2
         faFg==
X-Forwarded-Encrypted: i=1; AL+hErHCES5Ig0Y63uHKrxs/C6Ft25al5+0A/t7uaVrdI8zRYGqthEGBMEmsZ1yuHkTj2G6+sHRO@lists.linux.dev
X-Gm-Message-State: APuU4Z/jAfpQ2teib7mIx4RsKRnP2bUzGBnPIoLryPbGhB4fvaYAOv2I
	B1lD1TOldSGHVwFZXaz9otEEmez7qxWIWEbKFi2oxtZkjs5uQda2W+N4
X-Gm-Gg: AZFdTZfmUAkjCcsfkU1/j9EOJCvgbHjK/zVVmJcuq8Ino9iO2aH9c+MgRHtY2Z5Fhbh
	LL58k9EO7ljHwxXjWZafmD5EbWPQGbyYfj4F2vWk3CyzNm9obGTk7Kv6bf8SDJGp4bbtUBdTpOP
	yfTQ7hvHOg9PaT4XDbVI4OhJXtoPuwJV7UpQNOv98CFXaqmwzCHlgpgjh37nH/Mc4femztYs9dh
	IV2h+2qEiTBUQqEsLk7IIKNPp6r0ldqUdsAfsjGeogL6gfBbNf2j0cpuheuFIfSlU6wPQuA3HRv
	wr9W1OgCZIeec+EhQ92m1Iz+5AJ/WcRxWvO2wymKxRvQddJ/wzK8XFRlglOA35HgfVOE8CjzAmc
	r94nw4GEIrqOZx3faqgDAmiBspLYPUdZds3PcIvJTNbfGzhQcJ44VDMTV6jYgryowPt3GhgOEKb
	PWMoXIRmjQN8Lha62297xlKREmJFb+P5wdE0lwNHYbmusA1Ca2MtVavUAFCTtnqT0Iu8Jd5D+x7
	MyCWpLXhsWsoodpgW3Jxahu/ASPtXE/u5TMuiIiDOrkfzuecc7YypzNX5UrsWgOwwL+G66DMsfi
	qlqU/kTE55deo1/3yILIoU5nSA==
X-Received: by 2002:a5d:64c9:0:b0:4a6:bc53:2478 with SMTP id ffacd0b85a97d-4abb0d5256fmr81133818f8f.13.1796248490464;
        Wed, 02 Dec 2026 13:54:50 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:50 -0800 (PST)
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
Subject: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Wed,  2 Dec 2026 22:54:25 +0100
Message-ID: <20261202215427.798262-6-koray.fra@gmail.com>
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

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..ca088e7d636b 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
 	return 0;
 }
 
@@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_NODUMP |
+		      FS_XFLAG_NOATIME;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+		readonly |= FS_XFLAG_ENCRYPT;
+	if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
 	/* Case folding is a read-only, mount-wide property. */
 	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
+		allowed |= FS_XFLAG_CASEFOLD;
+	if (fa->fsx_xflags & ~allowed)
 		return -EOPNOTSUPP;
 
 	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
+	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
 		return -EPERM;
 
-	if (fa->flags & FS_IMMUTABLE_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
 			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
 	}
-	if (fa->flags & FS_APPEND_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
 		linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
-	if (fa->flags & FS_NODUMP_FL)
+	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
 		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
-- 
2.56.0

