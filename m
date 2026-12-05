Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480705;
	b=y6BSD7wfeD01MFM+OZZYZk39XMrKmbPp++6XOqrimxIHexS9KgifMDrMoD52qX9/jtIj
	 6zwkX7XP31BOKlwzKdQZ7gjxRicxFxmSzKCL2qqL3GM8586l0vrxfugeb8+G4mESH0CT5
	 VqQvak6sPlKyaDBZvpTC2VBLBaZu5/JuZ5XopFU+70xYXzGkmK8/ym1erkd/g82syVki3
	 MsSvzvgXpzUEYOeOMtQreCz8imeJEYtgZqanIKJnY1vvhWEb1bdqsWSpiP+Jt3hoRSYYh
	 Awxb+s9tXTvrsWVPsvXycNQhmWEkAHkiJIwBo0UPAJOZ8pI53hV2OwrbM4Q0E5iXyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
	b=Qza1VIBwkbALuNYNiLZQznuvQPqqve21+rY+cWf8VYN3XOt8JciupZ8Ijmmu6pONs7xy
	 bLDclZ+tIUy4wS1PGE0uty5LmUN7lvhJ6N2QMTuo+CBKlrqgGE97zynMPdgubokpJp9zJ
	 7mce0L4s2uVRsPS4505pjW44GFQ+MzYpfwhTn+uH5EHO9X32sTegrQ7x7G6WUqxGJzX2M
	 D9sF3WzODViwqVf0/FD/o99jhYpMwx5dlYyIsm5RZ/N+tn6CcTZ6AuJLqWX3fd5uwu0IJ
	 ASd7nqG9BUhEgcnMEq8uH2kBlyqxJez28Q2L07c08lIfNx6xehSB1+lmrv9l1TcSC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+KQTWkW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194B360A6F63
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 14:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194B360A6F63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+KQTWkW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1451930f8f.1
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 06:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480703; x=1797085503; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=a+KQTWkWPV84a5DrY7XWpFI+mpM/4OtcJ9kV0hK8S3HChG1IIjVywcavpRtca9sKfu
         Qx6R5rCBEMm9rMD8pteJEmzn64opafOwgwTpoYgaIRKfCoxrfhSMTBjz0+6oZRqfZMEh
         dycCt094C1jjex+cncRCVjjNawZIBV1j9DqE6C3xtmR0HTnhPdF9J00lxTtDLD/+aTu9
         EAzJZPWzxs4sV/hwFWRKG6jZl9hfNryxbliWfEhWNf+k9LstTBIwJ4DDhpq7sjc9b48G
         JPgovfeMd2jU7oNmq9ZZn8j3rTRRgzs+Y3yRosVFAw3qCx+ynKI6Xr7yYElXj8Vq4XRv
         31KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480703; x=1797085503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=ubncWB1ykd/k80ZC0+cIhf7CJuuWzq5M/sd9uFIN9o6MReg2wb20b1/+XdW83T29Ed
         Rc7usPy6FPY5VuvnYZMz7RwFx57AfFqTZ98IxOsNq7KNRPSlTkvy/KTbktyKx9F8y4BT
         0ZZt1R/K0XXf0httvm4503kFZGaDLNxAIc4mqfHs5ykrnTgmSq0ybLN3xL2hs+XppGIz
         nCZQ7hSf3cIjDKhCopAe1zTpiRynTKA5nu48xevoE9W73eD4tcBx+UI1AoZoLFXB0qL6
         lkrz3CUDLDsYiS9+yyGIgSEriZTyuUUpbZWPKHWEE4YXt2jYbqlqHiLC9RQhVWGvULCK
         UjbQ==
X-Forwarded-Encrypted: i=1; AL+hErH1V8hlParNtWrgiTb5V9EiFkF9sjRMohMvaD4ocJykzGd1B6fGi5i8N33/suOtuH9EWQUY@lists.linux.dev
X-Gm-Message-State: AB4q+uEBCdQFE2a9XphpyFnL2NJTKi5yxYu9bnb+J+AhqkEbPNRoIqtR
	l+eJQPExOPutBBLUj8toKO6/qD0kRzwHlwnVx1BEuecNAE3svxqnpWxr
X-Gm-Gg: AZFdTZesxauiOaFYlWfVYFUqheVdLCD5MzeR0acHmOPn//6P5JzaLsY+pGgauSj28WP
	BQ3/x3TR7vf1IyI+Ge2NDu85RgYkFB96rJ0QBzDpr4YNkWJ0vud1O0RkYmFJHiB9k8EdKz4IxVw
	Z0KjL3aw/XwVY0ubzMlm8Jau3sE3algIpO2Wrp6ofGa3AJAQeLuLNtiyW+rFKLo+rs2rLblA78d
	e5XZCIgQ8Cpwj3l6FGrmsXvnLgg8niWkrdpt2yLWuPvkVYa2TtIuJ7zEiTkUpNqAd6MUv4m3hD2
	r480XoliLopKSnKqVsPpseLii0Obg9qI8A1zolyp0jp7FNmByb4loK/iVo7YfeDsoAXBWMBnBzE
	QabOkP5wtrUhmngNW0F722Ub1soGxbWRlgK78y/fHTOyZQVaqzd0qdg2Kez8feYJC3SW3SXx6HS
	LrGMgO7hIVWC+pOr55oVIyobT8e438xxVVaa8hhMcxBza5vwBJU/4by6VndvTgYGTk5mUr1wqmW
	x1GvdI7fR4yEYLMNPmf0Qr8VDJC/Y50NEYDy+EtnsXTvh80mcAWoyDhHEMfcmuTFxRJcL7pVRsQ
	J8SWy0t66v8hr0ftBIqKGT7E
X-Received: by 2002:a05:6000:4a13:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4d1eb7d7142mr9650701f8f.37.1796480703347;
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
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
Subject: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
Date: Sat,  5 Dec 2026 15:24:07 +0100
Message-ID: <20261205142411.164484-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their read-only mask on GET but don't want to
receive masked requests on SET.

Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Amir, is this commit message correct?
This is what I understood, but I'm not 100% sure.

I wanted to mention the actual bugs fixed, but since I haven't
understood them that much I didn't want to just leave the robot's
explanation in the commit message :D

Thanks.

 fs/file_attr.c           | 2 +-
 fs/overlayfs/inode.c     | 3 +++
 include/linux/fileattr.h | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7bfd7651d1d8..7ca19364d8c9 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -401,7 +401,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	if (fa->has_masks) {
 		if (!fs_has_masks)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..8d4753fd2d92 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,9 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	if (!err && fa->has_masks)
+		fa->get_only_masks = true;
+
 	return err;
 }
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..3a8a00545686 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,8 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    rw_mask for set, but supports ro_mask on get */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

