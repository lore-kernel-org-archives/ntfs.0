Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751984;
	b=G1JdQYQGPt8FCwDbwdWE2e6crWo5fS3PC4ME0aaXTZYiFVBmRNGoeTuiEdt1ffDwWH5D
	 QR+r24Tf3l8UZxcZ97CiyFzThyzK7PdC6YtndtcaxczQXknd0fa8hSWgeFdsFJ1pnVr7R
	 fkAOicje5CiAGMcG0UvCRUchvopLF6/VkalQ/19pEF97wxVQZDmMgrXV2UlNluCKWMAGy
	 Tx2Hrw1PqloJ2zXO73sgXnjh+zEgoU96mEepilaIhoPiHWGLd9XpLYLK+A1MtIlp5BTzT
	 G0Frg35ie6ImBH+9/txsca04g5iTjyFn+q27qpupVGzTSCuZPKQkurTWrmqQesWgfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=tDa2ckuE+SCdfr8GNXmQIdTSFB1OAiqMQu07/3KM4ZhE4WcHgATSmA705DHK1iZ6qyjT
	 9wnsuV3MRVMWAf88+S/bZqDu6tfOLkEsDz52rnH0XKxqvlCrZUXFJXF87PyBYPLczG2jf
	 b1NquGo84gHAjdOUx1lkCcLVVFOgJUr7RgMtXfGiXJHd2Y+CXR1+ujVPLHSL62f/J6MiN
	 f/cFg+R7rwlgrmIF1dJa1UXa3NPkC3JrJ4+i4Q4lEqUVeMLg8DQRMeDb5Z8O7Mu8B+Alu
	 l+SH5dAWkuzSRg1caKy3Xk1fBOmxWfkfJtTeko2bopNg+MqFEZIebLPeDHYfup95G+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AgBEKW/M";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7B860A6F65
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7B860A6F65
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgBEKW/M
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso40976305e9.1
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 09:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751982; x=1797356782; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=AgBEKW/Miwhc3byEoY4fiFyrx6KemOCudWdInH1PWZGekhFLtVQnosNTgrb4x3q12q
         9DLzKDQgMULtVCvd9Cgl2ac3/H5k16+AqEzuLCdbUCm16+NORUTJuvVkr9lT4Y2/CG0z
         3xhEAAK2jjqm9AxADD6AOa5zwJSpCleAzQBu1hLGJixUbHbr3YmB8eSS/4b59enrEgPz
         Omnc9RilXJN91sDZEaAGqFj/TQMtLg/5IEyHDQNCDuCRfTcdBOPY9mXmeZ+tY4zJsl8G
         FYBHRV89U6mbRBJgWk6WpyuW2qiANQNZOUaY8VEpnwNtQav70BREsib2GU0Gaqjahglm
         iBbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751982; x=1797356782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=FH4T98bshhXj9xPe5G+VBY/22wlfR7wWTEcqsCtnTbyAx4azTBW2mPxI63TecyZPvI
         6nV3Zl02Vh/4vrCUA+E8pbv29KAeD8MeOKjpB8KYHrFvRzb6FoRB/33nixinJTFPmcNg
         qkdGU+L3FJ7ezHluu1+LxryZ3vwXfpFPO1G0DImT8nE27VZmAoXrk4qEbzeFrr3j+Yge
         RVgkfXUI7YlPlmWxBjxjhpSXBgXflLG9tCvogPsu5R/qK1KI4748VBAOKpFHDb7Qsbz8
         5nTKOnS94aG1jtIapDZvKjlDEnI9Jyo1h83doDB6TT+A02v1eih/u7J3+T5LjtBAlMC3
         i25g==
X-Forwarded-Encrypted: i=1; AL+hErFTi9tJChh7nmoR7TFv+Fkr3rIl7FBPywF3zEGSgyi/v1ycvPhdmNPiRX2Y7241GHTXONya@lists.linux.dev
X-Gm-Message-State: APuU4Z+x7Ud5Xbw6CBt7S32rWw5VBMb7KzdkCQHULGFv1pfkrJanS1Xr
	35Ja2WJ7WfEtAT2cMpddLw+uNXSbjGjB8tAuUGYHYlDu2EWA0rIMZzoz
X-Gm-Gg: AZFdTZdtijfIN9pRowYpepsMHWcMuJ2KvQAXbmKfgeLR4UHyADskezf/kSZVEQURqWP
	+RjvauO9xf8PMSdZ5Cmf1V9wZxLH1J6q4YOiMMUeuGJTYqkzEaXte9gbNYa2m0qs6LdvMBP894X
	BmcNl/HVwHXhlwz75BysObO6Qr9ujBe6ZnCtKiEtrcalqUJyU2tttEvz6EZhtEIJrLEfq+Yd4yG
	+l/0WsAGzd0Bjm+XrYMS9v6K8Z1dJAMxk7ZfcB7RPOY6lwq9riwqYeQfv3zCx4hRVAAV2KgQ5Dw
	7sSDOHkI7xwvvouiGLBjgHoFpz7n37Te3xA5QAiL7gpNfaJ/XmqHscvuOhvWHrz9RJpWvsdQaob
	QD50b9Bpp/DfT5m0jXn9Kl3clNHJmJ8PDCx8gs+tVfEmUlo6oFuwNjCkpGm+ecvAuD65qCQCrCv
	m9++d2CvDj9V2XTs08xYtrCsaWfzVtXR9Dae/bhoseY3MgTtsWGhG09tlSM9WlLUiSrwadke4Ni
	9YZuuexJdQ3ZnJzV9kzn9jDuN7UP3pQi1yh0bJVUDdIHDu9eQZyct8yvFT3bs0p5qu0gpwjy5ys
	Xcbmb1VNuNJgrze7OOkg34U4
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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
index 1f335dec37c5..1ae4cf0bdea8 100644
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

