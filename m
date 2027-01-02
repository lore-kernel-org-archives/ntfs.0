Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889184;
	b=orLXF5+NXdOn13uT8nQHDqzOcWI6Xktbd3M2bb6TqWrWIs8SICQS+o8w7m1fXvVVgO2P
	 WakkRsbhTW5fz8lljr7k7WlqKj4Yy7ZAP4ujc0GkLpZpvFhCrC4dt0PfaKaDYjB94SA3r
	 Gz9pdiQ9EMdyFy/L9iu6sljK77+oUSz2EJRM+GnY46gdopStY6eL4QWT65d+f3HgfTgFZ
	 dvR0LWkEPi4LV+JF4R09Dz8esOk5ycd0mq/7Ricb8CuJbdu+j+BAptaIDetGQ+sFuFYdY
	 e5LOdykqhKDj8o4dexRYZsEzv99bQmTBsjWglhyGOi1TFuNUmv6ags8QZ8R/61h+Ipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889184;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ItXpPlDRxFHh0gBTmJ7OK3l7MQF2IH03UsmjuNslDUI=;
	b=uR1TiGrqwGRBFMCOWm39axO/h9VD5fsue5NhbCvyHNNI5z3R4985qS3U5Nmbi+sQ1YX9
	 ITeN2FzGkDccgmb5XfCyC8PeC1tvYjKrO6ofEKF/oHXHLjEaYaYbZ4+ImUkt+cfhH+xY1
	 K9B0CsbbqUwkUBCV0gJmqG4HlM5TOEpxRi78fwTOeSTOzNs1x6wchJ9FEkEFs5n83Djrg
	 nYjzj7ScBoQnYOIZpz5Unch24sFLJaa639t9pv7hNXjfY5ED9XTWJOAfxceb6u53Nc53Q
	 NFc9BXZ13MzsMWCfCsveghZPDOjBeZdTBtHwy9euKQVplB6Df/DzPE3iULpbmzkM1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OKD+AZH1;
	arc=none smtp.remote-ip=95.215.58.72
Received: from out-72.mta1.migadu.com (unknown [95.215.58.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B086606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B086606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OKD+AZH1
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=6fdUcxWHvZLBD1Fjggn2Dmf0g3M6HHNl/ERLpYKQ9PI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798889181; v=1; x=1799493981;
 b=OKD+AZH132kFCUzE6dTy5ew1I7D3dpuYUe2H1B/XhNhJ/1PCU/ACQmmxTMPGj8iOZuNAJ0p+
 BEDRuA2dSB032jZRpFkXgux6qNTMF23uwSYTdu+dj1tvhh0cd4ArreBPZ5T6wi14d7LylFG6JSD
 RdwwvuGLBnV4rExuVGINsR1g=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 79f14f6b48cdde33;
	Sat, 02 Jan 2027 11:26:21 +0000
X-Mizu-Trace-ID: 79f14f6b48cdde33
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: allow negating boolean mount options
Date: Sat,  2 Jan 2027 19:26:11 +0800
Message-ID: <20270102112611.3930400-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151715.665766-1-baolin.liu@linux.dev>
References: <20261224151715.665766-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

ntfs_parameters[] declares show_sys_files, showmeta, case_sensitive,
sys_immutable, hide_dot_files, windows_names, acl and discard with
fsparam_flag(), so their negated forms are rejected as unknown options
although ntfs_parse_param() already handles them.  Switch to
fsparam_flag_no(), and accept noacl without CONFIG_NTFS_FS_POSIX_ACL
as well, dropping the SB_POSIXACL flag that mount(2) may have passed
down.  This is the "mount -o noacl" failure seen with xfstests
generic/696.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v1:
- Clear SB_POSIXACL on noacl without CONFIG_NTFS_FS_POSIX_ACL too, where
  it made chmod() fail with EOPNOTSUPP.
---
 fs/ntfs/super.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 6d861d171552..b146c51e5c83 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -116,18 +116,18 @@ static const struct fs_parameter_spec ntfs_parameters[] = {
 	fsparam_string("nls",			Opt_nls),
 	fsparam_string("iocharset",		Opt_charset),
 	fsparam_enum("errors",			Opt_errors, ntfs_param_enums),
-	fsparam_flag("show_sys_files",		Opt_show_sys_files),
-	fsparam_flag("showmeta",		Opt_show_meta),
-	fsparam_flag("case_sensitive",		Opt_case_sensitive),
+	fsparam_flag_no("show_sys_files",	Opt_show_sys_files),
+	fsparam_flag_no("showmeta",		Opt_show_meta),
+	fsparam_flag_no("case_sensitive",	Opt_case_sensitive),
 	fsparam_flag("disable_sparse",		Opt_disable_sparse),
 	fsparam_s32("mft_zone_multiplier",	Opt_mft_zone_multiplier),
 	fsparam_u64("preallocated_size",	Opt_preallocated_size),
-	fsparam_flag("sys_immutable",		Opt_sys_immutable),
+	fsparam_flag_no("sys_immutable",	Opt_sys_immutable),
 	fsparam_flag("nohidden",		Opt_nohidden),
-	fsparam_flag("hide_dot_files",		Opt_hide_dot_files),
-	fsparam_flag("windows_names",		Opt_check_windows_names),
-	fsparam_flag("acl",			Opt_acl),
-	fsparam_flag("discard",			Opt_discard),
+	fsparam_flag_no("hide_dot_files",	Opt_hide_dot_files),
+	fsparam_flag_no("windows_names",	Opt_check_windows_names),
+	fsparam_flag_no("acl",			Opt_acl),
+	fsparam_flag_no("discard",		Opt_discard),
 	fsparam_flag("sparse",			Opt_sparse),
 	fsparam_flag("nocase",			Opt_nocase),
 	fsparam_enum("native_symlink",		Opt_native_symlink, ntfs_native_symlink_enums),
@@ -246,6 +246,14 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 			fc->sb_flags &= ~SB_POSIXACL;
 		break;
 #else
+		/*
+		 * mount(2) hands MS_POSIXACL down in fc->sb_flags as well, so
+		 * noacl has to drop it here as it does with ACL support enabled.
+		 */
+		if (!result.boolean) {
+			fc->sb_flags &= ~SB_POSIXACL;
+			break;
+		}
 		return -EINVAL;
 #endif
 	case Opt_discard:

base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.53.0

