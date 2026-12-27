Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413240;
	b=dsmQXdq6znjQvBWFctlwVwoY/cSyAPbZTrkl7/9KcdCUJgY5JgwGrHb/pjfCCOaNukvb
	 bva678WRqT/E74DcHYDN92QRJ/yDI5nkEMuf/SGPeJ3EexEQ7D+9VbQ7yREYAX2/EeTuf
	 hGfiWQuvHYZUDGHuL1HRzLKfgmQ/uz+3EQ8U5fR8EZItiW1ScZ+ZD7Yz1rrFcND7XHKYk
	 NsPLNVmExBJxiqL+rE5s9IwTGMycAYTiC+dKPOSc2PJTwk3aQRxJPxt+L4wmADAS8RRCt
	 im14A0s2R6tSEaaOdCCZAItBfK53xFEKJXQKb/y+x2b249qfaFo+tQmnDaVoN1latJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
	b=XiJU4FZBqwyv7BLiutPz/uZMKxDjVapRXQRe5mdB0yVoGQKw3eysOHPJF5tCQ6/i+n/r
	 xxDTUzJLym/KTmXzhJdMNQKkOSXzSXVGwUlrPk3g077ZkhZPAdavmmWOt6p6Bp2W80Pz7
	 VvlxwxxhOR2rs9NlYQjzm+Wz0kGYQ19qGTpHuqzRCnpc4rWpEf6ZnhaKiBwMI0p9lMI8r
	 05al0CjfdiH+2bYApIZ+KVeXFl6xLZjsdyOXd3wF6YL3kjSl89sr8Ko8tsH7RyY0hPqk8
	 kb9oitn5jgM3MDUaQrhyZXoyh+zLAEl6ZPRwWmBIA3jSNrZlBtQkarjTUEgKHMOP2TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcF7GeR+;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298C1606A32C
	for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 23:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298C1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tcF7GeR+
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2889777a91.3
        for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 15:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413239; x=1799018039; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
        b=tcF7GeR+78VAdIbxZq33a4A7zN7/R7L/SOuOcYPK5ev9ZqOTD4IkA63dNvoeUUbTVU
         fm4hFBj96V6L/P7+U5cA0K3KEak49WjVBHbrdUcPOuHlXXTIxd8ymk+ld4K4+bILryer
         fijOug12ZBV8izBEv1FR+k3bebkHKXcbXoFXxz9W764yrOtLwRHx/qUQGk5DJb9vkLHj
         xmkXYWKKxVKOCnfWKx7TgrO9ozxiG30R5kU67KBuJcsITg6faMGAhc329PHxfx9dRatA
         i/41A4m305qq7lEqXajL9a/4C80vvJ0/LPaaO2zMiRO4YdPUrMSB0TTa0PHTfE/rSqIf
         TuZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413239; x=1799018039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
        b=I0CcScYW1zkjECtpdNV1sfF+Gqly4OfhhEOyViZBmE1ULgCg0uEaMKs7j88B1EPqj+
         YV861Nlu1YC2AJgNSeze688f1DrHiH0CYSLhVeUzhaTKOAMrLWSHKwuINBNEtXp/NRAF
         +tEXnPKyZjhhc0Vh2tpRFWVShvvhNGxY/DHdR7qWU3Xze25XKMX54ek55At2eoW5yCTr
         eqCTK65X2wiEEGGbIyVtTDlnvbBOCdisHSVh2I9hkADNoHjUGTsNWSxiTRyUXcWB0U+f
         UV1BPKGIIsP+iNmDW/3Zvo+diU+mWXGgE3tSW8lJ5pnLUXqPqsI7T0xd21fdCCj5HNCj
         Z4GA==
X-Forwarded-Encrypted: i=1; AL+hErGw6tJ0lBdrR5cxr2XHiwsEsycQeALtjvzc8+hG11Kna4MhG+5PRNkYTP7RWOS28SzFIuQw@lists.linux.dev
X-Gm-Message-State: AB4q+uG/4YKFKWQXU8fBrvFdcyHwLJeOIdctV3a3hAKIer7oW/Gah5jE
	YuS1AAwN1/KxITpMIHh4Km92/wqO9kGUjOVHZiQmjGnGW6zZk7eZfpuU
X-Gm-Gg: AZFdTZd90M+UwEA/RZNnDRN/R9OOhOcPPoEkyPmDQHuucUWng+VsoAuaeDuCe4mw/RV
	dN0NHlUKJHbJd1EctP35Acxz6egqNvoRWTRBiscCaBcj2NSMPHtt35EyX1MBdD7yBq4ij8fdFQU
	O0j/2uVhSur4VrZK9MuB4ybjiArWt5dwAC+FaMRQgVNnix6vPH9C+QP2JCnYASyoOPkfdkd6Qd5
	60qX7TjM1h6HvuNVZoFanq2ZQ25a+C9sZ3dz7aQlskMa98HLLpJ0ZeSCdWlUl36Ytc8VKjq3nyi
	/3BaicKSkqEdcD1cNLLZWb+OIZcgk3IxfiO3lMtkMgE6DH5G67uf4VmsK5zTvNjNuqT8r36w8OU
	c+nlnLPT989GNsppvGf7q1i1fyghBI/YwiDc3fuGuzoM3y9f17jZr1N3gu9s/2YCP7M5K3BncrC
	cEszqKHMzjsawnL+LdDmUM9qZsQYObnxBijA4BCYWaYdNAo+BftHKcIoryKFvKqsHUxi6Lz7Vq5
	cNKI+jfIUbzQwDe1ld7Zg8T9g1VcemcomkVv8RWUaEO3EsAGM8tamg8opxePsShlXMqriK2o0+V
	C36PVukMIbNzBuE+rgVrlrYM0DUqr8m23scxCIRa6VTHDEddfmDNO0TLTkHXdzAvqn3Fr3CMJoS
	Bp9IlKzW0N3ZT
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr15350718a91.30.1798413238949;
        Sun, 27 Dec 2026 15:13:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm18811083a12.6.2026.12.27.15.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:13:58 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: use ntfs_index_iget() for index allocations in fsync
Date: Mon, 28 Dec 2026 04:43:50 +0530
Message-ID: <20261227231350.1956508-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_file_fsync() walks every non-resident attribute of the base inode
and gets each one with ntfs_attr_iget(). A named stream of a directory
uses the same file operations, so fsync() on it walks the directory's
attributes, including $INDEX_ALLOCATION, which must not be passed to
ntfs_attr_iget():

  WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
  Call Trace:
   ntfs_file_fsync+0x576/0x1290
   vfs_fsync_range+0x1ab/0x2e0
   do_fsync+0x42/0xa0
   __x64_sys_fsync+0x32/0x50

  ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
  code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
  4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.

The volume is healthy, but it gets flagged with errors. With
streams_interface=windows and errors=remount-ro, an unprivileged user
with write access to a directory can turn the mount read-only:

  open("dir:s", O_CREAT | O_RDWR), write(), fsync()

Use ntfs_index_iget() for index allocation attributes.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed34..ab3cf142a 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				err = -ENOMEM;
 				break;
 			}
-			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
-						 name, ctx->attr->name_length);
+			/* A stream of a directory walks its index allocation here. */
+			if (ctx->attr->type == AT_INDEX_ALLOCATION)
+				attr_vi = ntfs_index_iget(vi, name,
+							  ctx->attr->name_length);
+			else
+				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
+							 name,
+							 ctx->attr->name_length);
 			if (IS_ERR(attr_vi)) {
 				kfree(attr);
 				continue;
-- 
2.53.0

