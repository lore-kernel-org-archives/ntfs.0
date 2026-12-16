Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383579;
	b=y1OQwAh9PMFYGnlWtouKGFjMetPBID2rSxhQxwcmgA8QKoYhwdAu5jKIilC+bxh0L7fc
	 WhnC1hcfmVM3J5f1AR5/oiW0KBNB1HpXfUVky2kt7pJ5XeQOHXNbmLCZAt/4dECt+3EiL
	 +yrYkGxqN/7G4xtEvpKlepLMr7dhbw9zTh1hs3NblgASDyrbYzjjOcXPr/Vnj1OCBGHMk
	 1BYAe3lQJtvvlekiBY5gz3idUIRgyN8IEdzzUVaJu4jOa+bWQEl7SkT5aspC+fjCqtT8z
	 LF601+eBO4i8+/r5X6WzTq3mWPn1ssP93uo6mqiE2Fbc28sVx17szzZEICP2c06eN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/5pXurwhNQQLcQiB1zw5hyGGThkXGh6W5H8s/bWgr1A=;
	b=buvvXHzHewc6k1veUdtsUPstbzq1W4T7TYogVOM7Y5aF+r6E5LBei/wPbagdlhBPtbXv
	 70K0WHmH3fmj+NvPHw/xBdjisU2vHn7CCwzqLR57JjAFmSfzUJtyOhU0Nfotc9NJff7Ky
	 nt1LmiFM8a2sMoTgkpJuJBRUpLWwSdQ/NsnT1Nw/9yY/9PL+vpIThoCXmjKRlSLKADDBE
	 WtCiWuBKd2+HcD9jWx9rQ/fIZEzyr/m2zAjFooYzmoIU4154DXE3KeksdfKdBB8o8yL9u
	 8H5zV+5oCX9u7ZnKXWgI/vA1paMRqQhdhsSUvhqghmo5BfigRCxx3eRcxVOGc4vnXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ak23FxKW;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4848606A697
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 01:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4848606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ak23FxKW
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so980784b3a.0
        for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 17:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383578; x=1797988378; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5pXurwhNQQLcQiB1zw5hyGGThkXGh6W5H8s/bWgr1A=;
        b=Ak23FxKWJ1Au3DjrvHjgPntOXrsX4BDTA1Oo1PB8ikCwCyvMB5pjMWlgY7silXomYK
         xrwO5gMM3A3qElzpmej03KWUQTxECqC0TU1hcM/0A67IKSrTbWeWUq5Ccw7mKDoofyq5
         H4snXeX9+vK/zssJGQtxBACmQQcag9+tNC+pIRCtcks9TfXLocJERMRyCJ0nrcD1EDHI
         7zC10yhd9Rzpx8nJUWXIV3YhclgnYB7amnDGRPwVAhq6PG37HDLF8cqrdFvUmbCqob25
         NSxDMwvAeDqAj+fp72ptIWYamlP+YrnRA73m/+8W1/pnbIQJ2LHLD/BYVXNJdd0QXWSO
         BL+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383578; x=1797988378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5pXurwhNQQLcQiB1zw5hyGGThkXGh6W5H8s/bWgr1A=;
        b=W08Q8DGCb3Mu1c5s3+a3PBpfl+DMW0DTgxRmElD/69zHrKbXo1AmFQ6KzhgDYuIlFy
         NTKX1l7vjx42Mp6MMWuPq0+9e4ZNIA63NyisxOMtROHg4Jv7OcksCXymrzDWKpq0dHkf
         lZTxljJ5WX+Qx+P1d2bLObIfvqOio2FvOXJiRaq2PYgy3unkl4TTmNSN8TwQiUpSjptW
         WDgNYc9l2PcVaBwH9X4C/66qoDU4Zj3HwcYkr7jvSh6MnC7kqmGYN5cUnvQEzWGd/s5y
         MP4QsGVMuElkNKvTkN8nKjl1JUj8YxuypM2WNmjfnWgfrow+RMdVCoWmvdG4MUKHQH1A
         wZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErGNGnvPJBnEfcm3LBXhda/bld35dIKwwXyPDHC7+JcASFk/c2VwXG4U6TVXdkR6Khju7qt0@lists.linux.dev
X-Gm-Message-State: AB4q+uFxriRi+8nVXyVRNsDYyZXqlQKPTOn/LKz7kG7VRe/gRYdEvIbJ
	BKoXYrE3DRJ9oYqxzfRtJzm9mwCI627Ob9QRW1dElgy7wDMbe17dMf/a
X-Gm-Gg: AZFdTZcacZjbPDmJtbsPPd5nHwvF6r7E2twSVUNTZmWQ6/2kEqulfQNcj63YhaluxgA
	S95TzpF3FvoQ2OXJtR9SVkXz6MuUd1qZMh44DpOOTzVaqGEfhOsueltlpS3YFP1iHCRDHiGrqwT
	OXBLKRVj2zD0rgJU9zSiesetF2DCGVF3YNZVxhDl56MGBsBFZNK7gNx5+F34k723C6ScpMNJo8B
	cSBnlZvTg4NgBbddCOcitwFmqmV8FjxqGAXWg4tfERwSjukM7ZEEPknoe2/cVOeNtYB7c0Cgnjl
	8t5/Xk4Mxqjm2DF0wPsmyo+JWakUSaKLZP68nlrQ4YgEDZiE8Cc6wsvWVQoNwB1QDKTMvUJmnXl
	B1ef1NYAKx6WGZ81HQ/TwibrUX1WxEjt0FfsXZJbMj7dyo3wqwAtMi4Wl0zOTJwBPzpYG7fX3ed
	rGDUZqKM7ZSwwH9NWNw58GgX0Hp1YQbOduRTAl6oNnDRCXgsFyHcGiKocIem+UsXCbIoYYJ+flo
	jh3uMTv9ArVap+2FJM50SJi/QXSS/ivMwpvx9nzAbQqfl/DGURND4avL4ZsuCp/wC9gMO/INoyO
	FVuKXvZD35FiSL8E/EWlqPMNCyVUkBGJSAZrbrBrLGWcD50H8VChVkHjBXXIvwQfJjSfjP5TeTY
	yQnNQv/QiAn4NISwISiYdM76Nh2Yqe0+nlQ==
X-Received: by 2002:a17:90b:4b0c:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b94c8e97bcmr320544a91.10.1797383577863;
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm7922241a91.9.2026.12.15.17.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: preserve write bits when the read-only attribute is unchanged
Date: Wed, 16 Dec 2026 10:12:43 +0900
Message-ID: <20261216011243.1293773-1-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Changing an unrelated DOS or NTFS file attribute such as the archive
bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
updates all three write bits whenever any file attribute changes.

Compare FILE_ATTR_READONLY in the old and new flags before replacing
ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/ea.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 64c9f81b7c11..1349b988e8d6 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -967,12 +967,14 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 		if (err)
 			goto out;
 
-		if (ni->flags != fattr) {
-			ni->flags = fattr;
+		if ((ni->flags ^ fattr) & FILE_ATTR_READONLY) {
 			if (fattr & FILE_ATTR_READONLY)
 				inode->i_mode &= ~0222;
 			else
 				inode->i_mode |= 0222;
+		}
+		if (ni->flags != fattr) {
+			ni->flags = fattr;
 			NInoSetFileNameDirty(ni);
 			mark_inode_dirty(inode);
 		}
-- 
2.43.0

