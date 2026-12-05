Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480710;
	b=MXQNkZkXSCiydKKTjAhamBcnRR1Wl0GOwu7bjW1Jp2zJbNn++OXjx16Kzb6vcl70nwfa
	 LXwOyCA1J6W9TIYXnsUkbzJR7XHpFAM//42ebbbM6vqLo6hgqsRqlz2DN/Urrq2Tp5/nx
	 a5tS04QLFFCYa4fBNmbVO6nazKyRh3wNHwqBU3zjpQOFw8LRt+sB+Uqa+aUo/2cvcy8PZ
	 sk1fHCDj3FiLpDcXqAES3T1o3a0WPNMSbBDWR3KiiY+DVTD4W2OmI8B9ypzwVib3qS7Hg
	 bDJYCgbSBYA5gkLJ/Pgf1JHNd8sh0sa8mcZISzdP0VcGk5QRyYc8PoNvim+BwIhcatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
	b=wwhtGvntpqSaMfewJ3v7RRKfyNtXuKeAyxoVoqXnxqBy6qq5w7LG8/HitsURp/N6A33m
	 SrZEln+BqvLcjVjhg9S6Hu6Xw92bNHXYLM1GFq/TWDQQm4zWHdRC7Kf7NP2XzMBMSojY+
	 J3RvGjAAoB0+5N17sT8niGQUrVwI8t8JC9J2dAmc/I6FblppSGenvaBYOHO5JYaFRSMEW
	 u2qN+BWFiU+jUFCo5FPbbLLJhjcK/V8r7zB/GBOdC58iKVqDOOkMirBaLCmvir458zkKP
	 ZAa9cfeOY5jw67Hu2RZwKTM6WXmaPegHKlRs5+vJ6Qqwwh9l+CGQra7JSFuflV8S3Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQZbgAAH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A676606B3D4
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 14:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A676606B3D4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQZbgAAH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so12492545e9.3
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 06:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480709; x=1797085509; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
        b=VQZbgAAHxFmr8NWsWVQcTpHqJS58+JNOZ9Z4USL+hJXLdKoxyjli0RoYRgXq03fSX6
         A7fL1Cym44bBY0pTaRvbMdh8u0ab532znWPh1eFsWhiKBM8arGxm+JN0S9YpZtF0/SAL
         PuDBh4CZwj+XedCUlUiSGy2J86Az+MTGUOc/0HWG8cvZA7jZIJfcwFrBnKgYpqLdaKG6
         1jkTo0Bd/Il3dC7YbzHusVJNlW40n2NyXMZevfRAqL7mn26Mcqm13Htnp82uCEwwlAEV
         2XkC8QXK7CHfFYp9F/auNInYj3pFfx81sVtKXWl5iWNxMbYs+xH0/+9GHYO+l9ss7eYW
         L65A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480709; x=1797085509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
        b=BT0eTtg3WtyN43B9xGAKVLPvphzs3fgTu7DxDn0ri/WR44oU2RHT6nt5uVROBBms+z
         ZhS2GbqYe3AxwCOphR57wfvK2l6PrAyZqufwuroVn+8SDG/lUJzjeO8M5aM+vxXSFAyU
         JGLfni8/0f0gGO2H9ziT35njqWaL1hbtouoc3oAkh/FHTNUxNoj0NHzOoWmff6IeJioz
         y7gj3UigNh501hxphs4ELlnd+ulrlryh5XGsL8vlz0IO8fS8+/xjqSYre6wqhuktse3g
         aAhOqDuMY0d/21d3s5Qd5h1KPjCMwVVq5RCJGLcrwCPp/t0a6LOtjdFz2kG6zYULNp1R
         YUWg==
X-Forwarded-Encrypted: i=1; AL+hErHrDO76Gb1QBgplFZA6uSpPM3i7DuTwSDp/n7VkX9wgGYvmb1ts2rcc3Fw0vm7tkgzuAXKe@lists.linux.dev
X-Gm-Message-State: APuU4Z8tWJ71l3DqG9KIOWYxW7W+qSRXoRjS+gPuxC7g+Nrt640RUbSe
	w0JfpcV4RqfolYDJMb2Y376tDRmHGK9PElVel9vxUH+S4ROupwVeQkL1
X-Gm-Gg: AZFdTZfKNsaUWN4QQsH2RHcr3wYP0oCQysDd+uRP73L0qAsyM7hmvOpWept+/DsC/8c
	tDTle33eziOAQEeXyce9reyPHv2GsJO8OiwIdvAdR1WQUelacuE+mOXRZHvCDF+bTDOtBzIA8TN
	JvbLmYvbstqD6Kpx+0VHFNaXZa+ock240NK08gfBm2iwZS9X8Bb3vFN6l+qmDmS1iNuOG53atq7
	SaEyENmNNk+80fxuOVMEhpKiCnqMraxY2LN6k13k4R07tPHfFwJL1spCeZKk/d3JKJPbpIhqoR4
	JWbX6O9hTVmthIpQQ2vGhzQMdYog19P+B5wyjgUHj3m+GiAXnvuni3KnovyUTjpO/bmfAdKq6S7
	OFJv6xaHZ/kFeIc0SIglfSPE9j602qo8V7nzDHwSZA2Dxd2Y/pkyPLEJ6XDWpOd6lPZtnJDHC64
	Dagc5+TC7KTgk0nCcgdU7JZHkKoRzxL6uGgXswS7ZLTcNn7onYbleZZ/vMtpIe48/sGBisWKMAa
	9OIk8nhWRP0xFIxfOjkrHcZ0iznAG4S40RLLs3cEyv8p4GaE4Rap8W/+uRql4wyhlzxeLwZPs0C
	Y3ABZDh6vxrtkPXTIpW0LSaY
X-Received: by 2002:a05:600c:1f95:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bbeb8f8b57mr101930845e9.27.1796480708577;
        Sat, 05 Dec 2026 06:25:08 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:08 -0800 (PST)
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
Subject: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Sat,  5 Dec 2026 15:24:10 +0100
Message-ID: <20261205142411.164484-12-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
 include/linux/fileattr.h | 31 +++++++++++++++++++
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 68e66e7912ca..f20fa46c0d61 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = NTFS_RW_XFLAGS;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
+	if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if (fa->flags_valid &&
-	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index d62b1cafea84..d237465153ac 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
 	return true;
 }
 
+/**
+ * fileattr_fsx_masks_ok - check if fileattr masks and values are valid and
+ * supported
+ * @fa:		pointer to the input request
+ * @allowed_rw:	bitmask of supported writable FS_XFLAG_* flags
+ * @allowed_ro:	bitmask of supported read-only FS_XFLAG_* flags
+ *
+ * Used in ->fileattr_set() by filesystems that support masks on set, instead
+ * of fileattr_fsx_ok().
+ * See Documentation/filesystems/fileattr.rst for the full filesystem contract.
+ *
+ * Return: true if @fa satisfies mask invariants, only requests modifying flags
+ * in @allowed_rw and only contains supported xflags/values, false otherwise.
+ */
+static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+					 const u32 allowed_rw,
+					 const u32 allowed_ro)
+{
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return false;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
+			 ~fa->fsx_xflags_rw_mask))
+		return false;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return false;
+
+	return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

