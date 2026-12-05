Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=YdPOeySjpPUA+C3BRZrShLiuPIkj6BtGaWLEGZq/nMIw9nj+q6Qc7k8xF8PygPBB85/D
	 4SxZ/Rt9zfQKdzKegT9WkA2AHmEwWEyDacn6qN1RKHcK+tcJTmxTWY1H08UyYMmm4v29/
	 +8Wn+YXryft2jvd1GLvkG5UDlGs4eXGnH7VMHzUJf7OBL/qYPTF94MNMik+sfG1iLxv8C
	 Yx64+dnwf4h3hrc8h1jCLbNaaCVMD7+4oEhXaXz0Y3f7b0u2kpNIMT1hwEPxrIpF0nxer
	 r09WgcubIqrA185MWHSRAZowhwiJaVKon6P8spjth6gfaJFUkme4T6hlNQXt3svnrCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=RWmykPWY7a10yBpbupW6WmpvXvBUKdBd4XSV0z6wWK9gR1j6PfK2kC18yBKsEL39IV0J
	 Y4txNnjhwdsla2tSYeOzySKcRdcRAtkRnBZC44bMbjo5LS2b+up5Ww9h6liVSlXJmpz5g
	 DoQgfDzVwIsEordr7WlZa2/OsI3V9p+SGIx9SQkrfeE1ZFnoc5acQRUQpSFaMZO+/+18t
	 VtI0ubBC3bkXt1a/uaDZz9XpLwClHoeeLzF0JEmnExrG8eT+Pfe4qtf6I75IHOZ+gPxd/
	 oGpvWoN7gkvveOcp2uN27FCKwAV17XtjUAVpK5oPKB7pnmnlFAomnYsT9cNJFRbDK7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCXPCNJQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCD6606A690
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCD6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCXPCNJQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1133878f8f.2
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=zCXPCNJQuuaG4bHD9vxhxQ5FcM+EYVHmHKPW7q09H1MG9+UgpWPlzWsTWAusxe20xy
         +fNc2azyoSH5+akOe0z0UjErqPaWU40I0NgcYJkzhf9cvLwMers3aOh/iGr10ToSZSlq
         N58LzHPe8cEwXmF6/ktJnbF4qpNWZsjQRQ0lx5cqlKMs4n2OQzRU/PjS9ptXPmR0Z9zo
         yKcYi1dFBrMhOawwGhF0suHe23TC2iAcWFeE/jYge9qZtwU7o3gakNf+3ZJgtqcc+rpZ
         nOLHNAnLNTq8hFqGXFo+S9m4A5oKWH4KuHjhtYR0iSkE72aynymBtRJ2039xKKHosTfN
         kysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=2vpnHt5/ixS+gwSClt8P3JvLFT+qqc7Bs9i05baq3/t2i/f4qHc0RSDLc+ka0Nwb/i
         lw950XDt4YtTGi3G8YeFPeQf/AxKu3zbHfGlrRV+qxtr8Xv4QwKQHJqWhe2sEzEAX6q6
         JMVK98hdldVt718KTFEILPNv/Zlu7ioNQL6hPWIxzHpq+EahXPPULGMzcqJxB9IBHWvz
         9AV6k+zc5YyFgzeJ5nZHrxMG15fXwzRjpQG8cW8Egv6pp7dFctUbg9pFqy8+MvApzP/K
         GnwEMXaNm4QwlHUmU46WGjoWEgZAbykUhXlWJwFTS6jOxyJB4JSWlAVAQXEsemh9KT+U
         XBxA==
X-Forwarded-Encrypted: i=1; AL+hErFWqGxhSjldlnPC7CzE++mpkQoSLcZiqqWzkj31NcJDYIaKGzyupHzb0k7yF1ZfRKy/WnKY@lists.linux.dev
X-Gm-Message-State: AB4q+uGgh+QXTJak9SwSPTiTUjN8AzrpjYbFDWjoAE6DuqsBiwClK6Y5
	53+KVkB9HNKVE2PMlh8QcbrNY/CQrfIdnEdjaSHrWO4jtAe/dY7KzQ75
X-Gm-Gg: AZFdTZd34vAUy0+38UCnozrHGzZpY7UPXRPM2WFzkjjYXZJDcs5Zk3LVoO0nysz7H4i
	XPjpeJGXEpAnwt/sP7o5TazgDrPDqWTVwbX70H9bqDawvAc7Wpl3VK3XHG7ZCpUSL0b4hUIOEFc
	07igVEKBB6LpGwWJ8a5sXCsDeF9rlcn0sZWtge2khaMj3wmhREzXWPuCXGJ6WcGYQuP+alY0xMo
	4yTHCfRsMS953NiEf1xaZ2nijddN807Mj5MwYrBWrZe9XLzNxD70Odc8kmy0BJDYUXIAYIqHqXd
	tW/ZCfOjDHcX7+6q4Jt9VZwK/GH3QrRc1WC9CPt6k9JrW3UOKc2tQHwN33HVq+W60jtoyj66jVX
	VaZGANjkCNdm6MWUAHCS33j05rWtH+F6Ussxh5WYAipUtaE1m/Xzx2TMBVlWQUI9coQO9Nz1luw
	JUqW7moq5GdHODdEVdonR9h+YCrIsOpBDgbnwoIa+s4HRb0Mn/6esUImM13l0EmUtFjByL8wGzs
	oI852MnX2uouWapLykHcoJ9tjp9u0sATUy3qGaYlkMNSt4JZZKWboYkqP7i6Gg885tvHnNyM3ZS
	BdYy5lmrLtrKIcLl2T4WcYX/
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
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

