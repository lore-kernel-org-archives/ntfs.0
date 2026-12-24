Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107999;
	b=KSZ176xO2xIQdifM2e6griNOSoBzGDJNaszUufqHQjWO0Qp9/R3+ojq15U07FO9VZK3d
	 H4QyePI0+9yz7MWzYZc4W3L2URKKQh6VuRW3yGIlHhLhl1HCJSCqG8oFyI9vHTAezbS2r
	 vHeSUSFunzbUrFtCD/BtsvYEg3VBm/tMZxf3EGj4EWXHXRtdzFRdmvDa2ITQbEHNLinDL
	 9gOKd1vptp/udhqt/0tFGa9wKNc5Eo6zu2ADzIcOUwjkzmrE8RNy9SvhtJFgfQANFCEOn
	 Dp+2qUYYYAZNoOhmk9/POG8MZz5LyERjF5mj/9M6bftDgJfWhnVwQc5+4JKGiDV/63w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107999;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=otX4sxUSfI25vkR2N/VaRlBt3XBbCQtLDODDfi0ybtQ=;
	b=QXvdZOHcnXpKtAbbd2OUdOGEhe+zv6lDs1VVJM3wc9rx1M7MgD4gCk1Ffnk/fBO8gxfk
	 knt0Zc2XUkJiTITBvH18fr/KblcWMNMrxpU83TCKBRx/a4vuy+fIeG5L8ftIGCEFFAr8g
	 K7rA7qVGF4lxa0XUem9JV2y6EavUqQPLDUNkzdhC/xU6fxlpniOqHJfKm4H3QYV1p0vMu
	 xlhiHg+Mydlw0XAavaAeNs8wRtfY8Rd6PBBfCgyjSEsFf0UT32Q49yvbftbiPH3QT6g1l
	 PMYykZ0nKU95rPhdCtTgbLgu75BakVirHs//WHT7wSs2vsoIg7G1rLrhH62QQX1Lgxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=e8DdsK6z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BBC606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 10:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=e8DdsK6z
ARC-Seal: i=1; a=rsa-sha256; t=1798107989; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=KRyzloLu03NdGJuQGkYKbQwjYXWgjoSmZoSLHaXtTe9szzudQNLWB7OJwExkLFzsNImsdpzsTgqUJ9y9ZiRz55Pk029JpmVYyyX7UZ0U10/T6CkWgplyKeRJG8tZrg3rJtSb4u2vPgWi9wnaC/DrXanowihTWLHk9PLCNE72MqU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798107989; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=otX4sxUSfI25vkR2N/VaRlBt3XBbCQtLDODDfi0ybtQ=; 
	b=iaIsPDsb4iah6zOeYLuogyUwwLoxJA+0+hpF7rl97mQsWcY3F9CGkcPgAVPuF7VJR6BDljTcahZLUDroAx3uzgxWnI9v+hS8RyrJsu3SQTtkZyfPxtRhRxY1iFL+sBcnLkVwdIiLJ26IZIYTysrKZYy+nkGeAGoYo16TQ0czsRA=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=e8DdsK6z5luFAeZOjyGDG24Nfg3BZTeH6dXICugc6J3Zh42v/b/ayZnsYiIF7k4QEMFnqR36ikuXqmxbvmQCdHvwR9Jemlf7LLDonceFuelo8p0jrV7FyRbofz7ex8sB83rylLs2rOCU0SCdj8Ql9fbjiuYMn+n6Bgc4QB8sCmM=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=otX4sxUSfI25vkR2N/VaRlBt3XBbCQtLDODDfi0ybtQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798107988874811.2175283978828;
	Thu, 24 Dec 2026 11:26:28 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: fix mft_zone_multiplier being rejected on first mount
Date: Thu, 24 Dec 2026 10:26:28 +0000
Message-ID: <20261224102628.1988111-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

Mounting with mft_zone_multiplier set to 2, 3 or 4 always fails:

  # mount -t ntfs -o mft_zone_multiplier=2 /dev/loop0 /mnt
  ntfs: ntfs_parse_param(): Cannot change mft_zone_multiplier on remount.

ntfs_init_fs_context() sets the multiplier to its default of 1 before
the options are parsed, so the check that is meant to refuse a change on
remount sees a nonzero value on the first mount too, and only accepts 1.

Do the check only when reconfiguring, and compare with the value the
mounted volume uses.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Opus 5.6 subagents.

Tested in QEMU on an image made with mkntfs. With this change the values
1 to 4 can be mounted and show up in /proc/mounts, changing the value on
remount is still refused, and remounting with the same value or without
the option works.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
pls dont judge me for the AI, I already got another model, but I didn't
want to throw away the limits we got for Christmas and already had

 fs/ntfs/super.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index a939484a01ae..1a172be72ae1 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -178,9 +178,11 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		}
 		break;
 	case Opt_mft_zone_multiplier:
-		if (vol->mft_zone_multiplier && vol->mft_zone_multiplier !=
+		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE &&
+		    NTFS_SB(fc->root->d_sb)->mft_zone_multiplier !=
 				result.int_32) {
-			ntfs_error(vol->sb, "Cannot change mft_zone_multiplier on remount.");
+			ntfs_warning(fc->root->d_sb,
+				     "Cannot change mft_zone_multiplier on remount.");
 			return -EINVAL;
 		}
 		if (result.int_32 < 1 || result.int_32 > 4) {

base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
-- 
2.47.3

