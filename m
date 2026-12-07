Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687557;
	b=0YB7yTJjw8TRxj8JIGWWzcZxkRx4SYJIqycWhhvQjo7b9xJ18JebHz754pc0uAPSvq4/
	 EqF7GHudjFtDqX/3p5Ih+s6SUbSPs2jNY7ENXNcMYCRe+WDKd8yC9Mvan380OE3Rufyc7
	 vZPNpZHtRIHBFcZ4yg0Mq8cDdcIhk5TZJAbWvx1ZPGx3d2SoQI29LpzBLCQjsEI8vVb0f
	 danrfHifKNQ8CVEOI4+txZyKPriJb6+oXN34bHdgv2aNjXzCxPYR8mASLvmUuoBJPCggS
	 ZVZYKv3hiD7it+US7cj4WsZzXdH9BxRaFcQx+EmbpNbf0gQQY5Dp9o3Hm5cz3naN1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
	b=tEsA9oBkEV/CifmILnZao/t0+aPYh0Ra79qXyjXui8Tzz5PZNhRWvS7ZR41ehJKZ5sYs
	 IUDp6xD0iEZyAQBrIYcGOgee2vw3vfVLFRIO0epLIshuYajLtZ2itYnyQpg+pAsvkZSCf
	 d/pNM98c7WTv3Bqi1BQVcN/fsAUTEmcDSx1TVlBjJZFMqrQTyK+05oNHMIkK6l5dc6OLI
	 FizqO3MEhbufJm8RD/EWqpbjciBLwZ1JGD89CElun4KmtIG3pP4j8lPZ6cmv1jbhuXIHS
	 RjCHaJRVtPpiSoJ/6iFDzIf7Cb1Yqm29wBheW0+S26aO9Hsfl+atIAvYbTMC3VjVYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScKS0GxU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E4D60A261E
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 23:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E4D60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScKS0GxU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2731054f8f.2
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 15:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687555; x=1797292355; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=ScKS0GxUvd3EqGNvk7D8RKsKD/sTfKjtFVVH6P6CsXinyTBVNtlGq+Ec5g5ctfY0W4
         3d4oSvdp6UXfOqGbUB0IR6pnw2TVKMixU1Lu1DeuB8UbInfW49FZ5RirpK/hTGE7VmNX
         oXzJ1tp1c6/2Q/Vhkl3Z3IN3/Bq5ndefMI9d/d/30sD8121rBz2/DhhCsVOEf9nLLHR+
         s8NQcTmkbpLBPUBIc4Zd3vrOSy6mkOWOsURcmpvNdxiqfE7M/4Z3bsDtHBi+FK/RMLNy
         m7+e6E2XRWjXTL5Sl8VIlvyEOl99hRGqe8P3hFgGefn45gE/C4a1i+JQBcaI11X2SAIX
         3G5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687555; x=1797292355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=1vHl/5Epmfj9n/5HSiisWw0GH8jXpIts00KntbKrONtmPZRwgglfihz1CqWoyNhYgi
         ADsTiT5oL84YIDhppQgdAQCQuYaoCfebhfbnSHYS35Jqd+b3oEMxSVrlzyasjIINBbhR
         yI+dExLdbcscsWx9/A5mxmgiQl46Pgu7WLa2FrbIzJtpijVxR1kBV5FesgLpgsIGulOk
         KGmzpzUwvS3yaQGzCfuEGuhtMQf6SrLvRaRLwxtVDQ2w0997RjkgHd6UpPh5cDmV/kng
         /qDn533mi0quibQP0aQV6C5e7wH06tgJ6entZJ2rNRPW1aw+2vUrVrc1zK0L/7flICXy
         IN4Q==
X-Forwarded-Encrypted: i=1; AL+hErHEXDpESIO5sdMbnTMGh+kPAbsWCF8Ho+CaXDEsPpatlbDZLgcQSXZVzp3ZdKFoPU4ZgUxh@lists.linux.dev
X-Gm-Message-State: APuU4Z9vbGtr8oEDovy72qBfdGWLcAgPUb4tNQ0/AGADcWltiC9ejIeQ
	VHTy6OL0nR9T9v6GM5Fvcvx4MYou0hwoZN6dVMd3zuqsNSoHV0olMMJj
X-Gm-Gg: AZFdTZfc7SWfvhwAZ5EIXEjf9KKbDGTU5H20BnA8N20/nwnxU4NWKnk84neqa1PzPI5
	eMvZ9Ht68Z6i9SGhSRrzCad+slKFppMnhZjvOoWvkBP8CxFtpJkf0+PP/+doF45YyBMn55IqYUP
	OaqT1D8mqljmMigGIQeVbogiNAuMHgln7saLuIfh0TZ9WLjsbVV666KOiuZFUMCkYlXoEXCgJDp
	InJYplzpuJU/+97WzwFGJGdLtQ1kqn6ZKhTK3jtKz8qMWps9Xs+h6Qo+srtPNKXJnLIzvDflfO0
	MMa7a3fseIlOlkuySQ+M2X7vTDe58kv2a5ISGm7w5nJSM8U40NcgkY6hwD7ONQ8xwK97rgXKbcg
	QZ5uwME/KPxkLyuhFi/mJQN7qnzKVDZRKJRlNtykq/8J973Nehd7bh4CcG9mS/SYv0w/OsdpbvD
	1cgHqkZgafsUD2ynrGK6SX+QiiuDGTnZQ9ZSInMUO1KzM2DU8gn8o+2ODebX6kfBEFKHVBkiMKp
	aVRtVNSVpxdNUdJyPYmES9K5Jpg7CS0b8JFPsgO2eTk2ZJldSPVojkf0VJGM9czXY1MKnHNVI0B
	uJZZ2V1IseB717+rCkPPEh3TTH0ADtEhfJKvuA3491NBhw==
X-Received: by 2002:a05:600c:4f88:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc04de39dbmr47843305e9.14.1796687554593;
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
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
Subject: [PATCH v6 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 00:52:01 +0100
Message-ID: <20261207235205.2180813-9-koray.fra@gmail.com>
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
index 0294ce4c5bab..feb67b464373 100644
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

