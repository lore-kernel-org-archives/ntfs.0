Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920216;
	b=lgfC3PqwJVQLNk5sxua2898ZrtZiB345iIc35ddhYfaLEROB+g8bgjZa9/nh+hQAXdYg
	 B39ilQocY0+EQdXdUckIDXzw2I+BlxfF0XKmF+r8yhxiNpXmeFKYoLpJ1DZ6qZpMXwLIG
	 +/OXDREzi/AzJ7TNZeZw5xSVwUDFcwj4A3zMoaPJEgr2BLyh3crNurbAbW5R8gzRuiZXQ
	 v9Wt+KH5ocD7U5j6ao3XZGvx2vUXSAbJ3zyID3bdwwbiUPuDTA5EZK4dNiU3Aa+WIzBh4
	 8EbB+QWVC3DZnpcmqRP7600YJjxFKKxoD3mnXr/c78bL/lIdOjYoRW4v5NrpM2UMiEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
	b=RxZ6EVQ9xwbPbllORxJJ9m6WxOkSOW2+SfwRwqQGu5gvApiD/JwvSl9tyniUJrLJgqVY
	 p3GZ7iD83oWjgTRuPyUd7QxdpF/YGzQ+o/nf17JxQJBqM4t+oDEeDF512tu3UpUCucvbj
	 Uf5cuuOem0USWHvitoxUanwTfO97HhjkvLo3YTQy8M5y/vGdXXvYxPvzpFtohMhrMff+R
	 8+SSyOYmTKNGgS68Hhl69D40TSw7g6mfpNqFE5eG0Sy35k1S6CTbPpUp2Of0BcJQ9tu9A
	 tCu29vtKpA5x2LCt9TwrhXM+mI9WI4DBgIWQaGY7pMt/f69OW0TXohy0jgbIXBhjlJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcd+IQnC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B93060A2607
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 02:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B93060A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcd+IQnC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so118555855e9.1
        for <ntfs@lists.linux.dev>; Sat, 28 Nov 2026 18:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920214; x=1796525014; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
        b=gcd+IQnCZ6rbQIrzij91vdTZtL6iWHUZHE8O+ZiVCdWgPiP0nkiW2xQwNwM/3GV22M
         RKaqzrjxImzFYdXbUA8YFScr6fn1HxpQznWNAfInsRlLIW48Evqaow0LfJ+xdLCxSrtg
         tKl4Wpvg4ANYYmv3euTCcbBxoOuygaQ5KJC2XyhWAuc8i64T+IHiQGR9hrfXPA2DFz+6
         vSGzMQIz0vxdjRzJ5tCCsUG+QJzznLxb8FTrclzpTXBHO5cLIocViafxPoFUvNhGv6gy
         jez2/Yf/W/dbhKpUniKFzLcqLwZG6L0W+G/EpMcL/nS1P6Hp7AUgD+8iLDhnklCbpDi6
         10FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920214; x=1796525014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
        b=v5tknb648thNegaoOQM21VK2WRAPZEAtRxqQ3EbFy9ix28GdJ3QNSjTNQjC+Kt8qdN
         yIR6nmgsKXKjG6bOeluw5X4sxErKy84lTDFF6ZprutSdwoP9vk7XKuUMetlzW8wCqc5g
         QkustrfA3I12nQOqle6Sz1d/3zGOr+rIpNi3k7X5JYd8zGBkrDVae4BAhLmu/Gx74nO7
         U065K7jS5/KWRgYmOLKKqOGMTeGvzc6LF15fetI84tP8GZberWLTWCKpME+dRmeaRgef
         clnppO6jZUvFoGozBO7hqBJxeeeKMLHuUvh3jLim+68WmxQI6GZTvFLnRJ75oTbHxZ94
         Hf8g==
X-Forwarded-Encrypted: i=1; AL+hErHnXhRxwyrpuk0oZqsBGdJNG+PAREXBYBxGd2Ex5lmh8ZmFEkzfxFMLjhHasXXfxFprCYby@lists.linux.dev
X-Gm-Message-State: APuU4Z/r58A09aYEgah9kP5QLzQdd8Psu3mr+halsrOqK4/DLEXMVBoa
	avShS/5JMXw1HlhGXk3qrWMfY1Z/I8PPqtsAc49Qw3HkUBYGCk6ibfrx
X-Gm-Gg: AZFdTZcoRAzlbwsLH1c5w00e9iGCDhCIifIbG5wk08eK6kYFaeREOJ6gzgYCJWt+oGn
	v70JfEB7WIAzL/dPQ+Nl56qKRpP/GA1WvwtvHAO9V6M6f8xmsc+2wR4TUf6THYM0QuEcAlBOe9p
	RQD01m0Gli132+Ez1sq2pgA2od5et/NnJkUu7+BF396Ty+CABhNE/xDUulPWO6bZpnqkhevtYXW
	MRHf923sKoV3aPgsqdhNtPVfBsMuEwyevzD6SxDurg8OKeSTj1YXCDH1sY0oRFEoU9d3mO6zToF
	9SSoMPWyc95Sk9f2H8BFQL+ZAoKr3kLBWyjeBfQwn0nC3ho+RzidA14Sl/bRYSHqyGanWat4WGD
	38r9LFzdjlFcxg9HQyLDDJbVTvNBrc/P6N1umwiDNxmjMZc/iWwPmtZZ2Lacxsu9xeCkC6T7HgU
	iZAtAA9v4ARz8v2c5727oROfIUjgI6oiAz5aTweJD+fjkhbraojYm/+u14V9GevQ6MlX6Zlta7s
	ddlVsq49nHgW7xTfnpFHWtlqpcVp4eCDzNsES+vyOJzcNm9SMiJ511ZfKpKA0GgnCLpaUUCEW8L
	LYIwvslR+ppIJ9mMUYZLtdMJHhr9vXl6/gw4S1PtROHNIw==
X-Received: by 2002:a7b:c4d2:0:b0:4a1:d291:d863 with SMTP id 5b1f17b1804b1-4bb861394f1mr489784395e9.4.1795920213687;
        Sat, 28 Nov 2026 18:43:33 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:33 -0800 (PST)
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
Subject: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
Date: Sun, 29 Nov 2026 03:42:31 +0100
Message-ID: <20261129024233.2361718-4-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
_masks API upgrade for fs/ntfs ([1] and newer versions).

Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
for some filesystems and read-only for others, to avoid breaking
existing filesystems.

Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
all filesystems.

Also update vfs fileattr_fill_* helpers to convert these two flags as
well.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 8 ++++++++
 include/linux/fileattr.h | 7 ++++---
 include/uapi/linux/fs.h  | 2 ++
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 5d3834f4405b..314d779e41d6 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index fb158269b4ea..9a8de4190133 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -12,17 +12,18 @@
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FS_XFLAG_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /* Read-only inode flags */
 #define FS_XFLAG_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FS_XFLAG_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 9834f6eee000..c1c487d07d29 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -270,6 +270,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.0

