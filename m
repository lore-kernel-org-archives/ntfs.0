Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827218;
	b=j1PcY+Lj8q6NTf1knWIZOy0exaYM18iJRWye23RgxtWQzK5ZOjRVhUgWwPYhEwxduPth
	 fN/jkOd91afQLvUvaXzb9REKOEXTsTbvJMAQfYiG5tvsErbs69DajWmmDSVkXRE6GPexJ
	 i0z8ggzth0oylWWXe8069I/UsHxddcqKrzIMTEyXRc01OwMACn4MtFQ0z08CJYDjjnnj3
	 /1wYdEWkRooc+xpZw1t6lKrIbuYMg5QWggvl+GF9d9T4Tou3yW2MvEPjJe6INVutdeyFY
	 ZvyEq0RZus8kXs6O4eVmxHXugzS9W3XKdBt4m88pV0NmKerW/L73vedxxOr4Qh20+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
	b=EqalO0ZTWgWsBEX0O4tlqgWHNGMPJ4dcM4rV3KsYDuJ2gNYbgs70sEYATHQy+O56B++S
	 8YyVBVfWZH4hQpbX81hxdnFTDLJi+EPrkxAneDy1E7lNFe9zRj7TST3l0zohZBbhv/uQw
	 aXURZfqg0w6YWnFLgC+dSSIWYMwp5FHLgkymoiMYQXk2GzjXdff1+o3DE4afzv529qSmF
	 Czerpuque8CpU/iWL3c8rNQFnq4CIwz7wNj3KHgtqzsypDmRuAo6cxGZwDBNDLJ+/5nIh
	 ZABJH02UMYiFMBJ7P7cQhP0URi4ZeWae/lGDkJ2KIUP863HtQhSPIQuDNJXqLs99x+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2felMRJ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C183B606F7CC
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 14:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C183B606F7CC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2felMRJ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so757494f8f.1
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 06:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827216; x=1797432016; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
        b=t2felMRJC42tZMBKcJuoIFDjjGM3j3uieMD+h/25zP7Vx9KYnxhM9S6ZVZBjvehIpS
         1p9YrC0X1GayRlVHCq9RIOgfsXBw4pTDx+oGYmzUoQArWVRsmsJ4igRzhvqMn3SGrQQT
         TF4r48Rp96kNwoAUOM0og+MaRpAtpFajKm+uKTfmjCMjvzZtj0IPuifYFOClfRf1iWPc
         mxTfB0EppLTXvjVbVV1opEtirTzVzMojXGaZuTu58GA4jPhurOtUy1cLAy7N9jfQl9GN
         hk3j9sn4BKtiI096gPrBw4P4P+sCKycHaTcHBgAtF7sx7jMTwwdi9WLKTAh+FDVLDyDS
         p9Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827216; x=1797432016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCtqlBZg4IyRmPFznlPRxd+6XYVRf1tl2yPl+rO2wj8=;
        b=ZWna3TGA7k7TRse7qvB7p6zVjHu0W8oRK4t6JA0ypJjRi2v9j1GgG70K6I+e5wCTVX
         JUVgBehGaWHxgXfWiqtKvokLwacq0QejREsHm1gAWXaJfqAzrwpt9pM6BxouQ8Er+GhM
         XBndk1tdOcCW64IpcuKC4wJ/m2mQkGkaog8dnN5SPTjBepCtOxflh7buMKxWEZlR2FUC
         0+/Bvj4Vv+RzpowyPG2DGeiH67/76I+pPnUOGMqF8cVaUGvNaW2BxYfFtPDm2TVjjT4F
         yKnZgCIuyBl5/DWh07x+DXraHONEnSyaEiadrOnjmR/1m1TkXYtx060R2WQHHhCvYTIZ
         R+UA==
X-Forwarded-Encrypted: i=1; AL+hErGMbRsvbPWcyks4nEBdaA+F+zFJwhQhDftUhA0bT53MoJLOWrJt2CYt/CtKFOwtUk81lFWO@lists.linux.dev
X-Gm-Message-State: AB4q+uF4sUiCDNpKlhUly8kJuMRsa1X1ikiETUuP3NFOkmLaa41v1Z78
	MCGeO4MavwwdQ2t/s+UgCkLuHUm7Zk7yKCV3gJRU0BSyHKuyvkAhvMkz
X-Gm-Gg: AZFdTZdFvPQ0ZmFwmZvdY+/w1zsqEI3TYAmeaiFhkpSPaCNAWCTOlZ2TA0cS+Ft2XYq
	E24VaJ7MOftEClY1x7GZYP2H2EzXY48iDsdoCHpY2qjVh85wJe87NfOvlMF2lXdWmKJ1udkdBSX
	VCOTutgJ2Rt1Coal7kfKWA82UijhL8yIPKH5AhZuv2AEq2detgRQUgH/9kyBIyC93wF6KBH3TSu
	aMnds8xp/veN/tH0WwwNv0w82ddrclASEuFzrJ6V5pB+WA4G0/6nGahHs8gCr43KYfG/OF/ZP0K
	96FUzKBM6c0J+/dPmyL0VO0eNGT0PwmHoZA1IJa2trJIpFxIfBrZ1Y4RG0gW8F4+bqOI7QxSIax
	z0T048bEnNaAUTfciyMAC0+BFj8s1vONhj71sB/jW5D237sJZ+w3r5b0EQy9I72VjVaeq4eegf3
	2sHfUy6xL1QB9rIchtCyLDWtvvSHGLzcBqOUeGPmSFpTy8n0P8pyZys2EnHFNn6vHUJ9I6aJ5gP
	Gn/AYyi26yO9OAgJnjomHlKS6Rp6mEKw1DHzAf9WbY8s8a/jegVW3ZJ24fwls2gVtN4tzJyjfnU
	JA0g7p69YBvBSqsxvxYYEyDV
X-Received: by 2002:a05:6000:299c:10b0:4aa:6e52:23a9 with SMTP id ffacd0b85a97d-4e0487984f2mr4190490f8f.15.1796827216050;
        Wed, 09 Dec 2026 06:40:16 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:15 -0800 (PST)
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
Subject: [PATCH v8 08/12] fs: let filesystems report fileattr masks on get only
Date: Wed,  9 Dec 2026 15:39:47 +0100
Message-ID: <20261209143951.211723-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index da149f79e760..a56363299b57 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

