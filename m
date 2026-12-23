Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048746;
	b=nYryR6hBswDaHk7WmhejCa3MPg3uEUbkDLNSGQ2lQQ5FWRrl05Mn/bUjB9ZqOUBpHTcf
	 M8ojRTqXBQcYlxqXuslVsS3z9TM/hnRo+InREQK3GIAriZYzAahUSi9VQEiVYZhYzxcc9
	 +9faZP6lsovZKHg1YWQ3nqqE7SEZlab7Orm0wPxlwR7qZCWk2W+sqMMsvp2Fw4mstcOVD
	 ACUiyxnIp3qzhynXtqEoEKgbW5HX65HLBvaCEarWXY6pcmB+20TwrNQ8tDFvOWelrwm8T
	 fMDo+R21hxwAoRi5fMC57fqxwXf/vGEn9l9Rgnen8zi3aRx/uFohFn2G0BGylbdUC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
	b=widPlgYrUnDvp55cuRagph9TjmS7/Yk2gnsn5pTwe/7XIYisocw5Q3TdzGLQEU6GM9zF
	 +HBYpcZ/pGp8UADfHhYjVrxDCX/qpLloT+Tl0n2IIJSxwPu8//ssXbOx6B2qw3r5kMrKc
	 SVpUXTAIgln5kV31IxY6Xu2HUP02ufBGqi1twzVquefU4efBvTM+HBBze48PbHpRFRVlu
	 DPYMYk+WdyHGtIYdsYFHEAVNwuWXDBDrX2k23R+hdZUJwccZQ5fJnAID5eCIcYWmOPffO
	 nL+ckiX0vU8ZyavfDFFDa0TrwZ7SFHYfO5LG3EQhn0N6G7yihAX2BaPvgE1ZihwINiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2YpFg9D;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EDA606A333
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EDA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2YpFg9D
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso3753845eec.0
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 09:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048745; x=1798653545; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
        b=G2YpFg9D6sDHFoHk5a6GJFejL1qw+6IyOUTLX/nh5EVNvhKTU8MYnmOXwMZomU0kF/
         1QwdFsgJfJHwTgwy3ZTAlPDXMBC+4kkBQhBVSCI2qHTClKa+dOPCLjaoeNOGXcvhB4I+
         hCJpiv6CgxqXI1W/OKI5Pmo+YCmkPkJjg13s36AYI3mynZjuaPM8Y7gM/yGvMqcdtenV
         TpDsylL/hfaJ589sXS37AqoIUlkqQcclgSLHpQWc5Mw3y/470bYRQadgIslAYj+vpAi9
         o1VL0uTzfMGe4xsB0tc1XBWs9/QWoYzAdsz1gcF2GhQnIl1RjqsD2Qc2CSRTGc0dPM3G
         vvWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048745; x=1798653545;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4hDPR2dllZa9Z+S/4ZgPc6QCV81Q9Tee5iF0wpBITg=;
        b=eW+/IwdmFN6I1GcTpPPM9WNOjYMLxHca/BLeqZawNgCVkISJ1Zqx+ctc32n50E9ehb
         60yy9lmhAh2T89biAy9zjKpgGpRICcljJYVJRW3YeNvE8hiyJCopPjJKJvU2QMqRQnvz
         JUEzNBeF8HaLCo/17YblLIXM9iAzUN9+XQ64yyH5XClSgrzPpX5gmnl5UFgkMGRoKRhj
         vlLy/rQENcM/Irhbw4bErpJID2x0ERlxijXgQeexdrqnV33xgI0dYS2RgAmtlIAFsAse
         uv28LhT72SGRrefdORNeQLYLBGkCIaXrR596sL0uGfKSCqwBOA5mEIDcUddjv2adbIzf
         MroA==
X-Forwarded-Encrypted: i=1; AL+hErEqCUAUtJRkJw9DPtB/gVW2lhhq6N3WNG8aDavVTbafn/hFxTdxowFOgy3Ncvl05lge5WIk@lists.linux.dev
X-Gm-Message-State: AB4q+uEncW/SdhNNsNEx1xdoLkhkOtfakA1kag6I5hlsN44LSuVvvdAE
	vfiwR7Fu5X3GCiZBBx+vpbcFUUEvLfxpSdA+Ms5kuoJ9Ofvetht2YZj/
X-Gm-Gg: AZFdTZesY4pHLEZFqCso5cqumEOUmy8/hHLd1sm8i7t2owxGm6gKLOkRST3g8O0OIgx
	azQx143okZ60n/F4WC1rZ5tzZvpn2e6abHX5hGBFKc5PgvAJ5sSoheovRgbzMbI9QzkmRRMmNnq
	2CJ8uU3zWga64RB9CtiDqqay7/h/He0u2aQkHrQESlQtJXdjuwXdg1NGsLfIQLVeZsVSqXqJSo2
	AoT3TRD9dg2HNfa6u1vyo2ybKCwyJmuBpcnKds1bVCWG/Z5O2WgBBbRO5bI6hEMp8v2kIgTVfaU
	IIvUBKhGlxE5VhLMVf5Mq07XzovJXGKjZwzX2J86N60E5pXNResU/yqI01SY810UJor4HQzC4j1
	mqKDp2BVg0GO0cWJip8nuiAuU2FMqsICYVFNmptsYw+H4bO4xGd7eBZe4q0QSKvruPjLDWfUIjY
	MQIu8NXxhf+AY0Cd9HQcF3Ix/+5NHDnF9WqsTj2+4L4L/HfsW17eZ283NbXQh3W537++MHDTLAt
	tRMgi1H7i7haE/c8pxX8w9h/H3v0ecv/EZ/Ms8Saddtw7lBakjAj6x+PndHy4AE9M7GqvjRX/JB
	kaYryGlBlwFqUoRozDCsNPjunJIN8ZuF6YdXBdRXTexqGbg746N/b85DrMVlqeENp6iJTPRxCBv
	6rI71+EadrmDIbKc=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr8941987eec.1.1798048745168;
        Wed, 23 Dec 2026 09:59:05 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm43863261eec.20.2026.12.23.09.59.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:04 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: validate collation rule of view indexes
Date: Thu, 24 Dec 2026 01:59:01 +0800
Message-ID: <20261223175902.94032-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

The $Reparse and $ObjId view indexes are expected to use
COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
rule makes the lookup path call the collation function with a key whose
size does not match, leading to a stack-out-of-bounds read in
ntfs_file_compare_values().

Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
$Reparse and $ObjId system files, and reject keys shorter than a file
name attribute in ntfs_collate_file_name().

Fixes: af0db57d4293 ("ntfs: update inode operations")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/collate.c |  4 ++++
 fs/ntfs/inode.c   | 17 +++++++++++++----
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
index 5417288..8a7f168 100644
--- a/fs/ntfs/collate.c
+++ b/fs/ntfs/collate.c
@@ -100,6 +100,10 @@ static int ntfs_collate_file_name(struct ntfs_volume *vol,
 {
 	int rc;
 
+	if (data1_len < offsetof(struct file_name_attr, file_name) ||
+	    data2_len < offsetof(struct file_name_attr, file_name))
+		return -EINVAL;
+
 	rc = ntfs_file_compare_values(data1, data2,
 				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
 	if (!rc)
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index fb84328..1003753 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -1097,6 +1097,11 @@ view_index_meta:
 				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
 				goto unm_err_out;
 			}
+			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
+				ntfs_error(vi->i_sb,
+					   "View index has invalid collation rule.");
+				goto unm_err_out;
+			}
 		} else {
 			if (ir->type != AT_FILE_NAME) {
 				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
@@ -1196,16 +1201,20 @@ view_index_meta:
 			 */
 			extend_sys = ntfs_is_extended_system_file(ctx);
 			if (extend_sys > 0) {
-				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
+				if (extend_sys == 2 || extend_sys == 3) {
+					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
+						ntfs_error(vi->i_sb,
+							"View index inode is not marked as a view index.");
+						goto unm_err_out;
+					}
 					if (extend_sys == 2) {
 						name = reparse_index_name;
 						name_len = 2;
-						goto view_index_meta;
-					} else if (extend_sys == 3) {
+					} else {
 						name = objid_index_name;
 						name_len = 2;
-						goto view_index_meta;
 					}
+					goto view_index_meta;
 				}
 				goto no_data_attr_special_case;
 			}
-- 
2.50.1 (Apple Git-155)

