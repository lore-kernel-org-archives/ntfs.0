Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368463;
	b=CH03ZodcnBiO83/nqjrf1nGsca13Izdbt1YW+iviZpei3HkxoeXTNe+/sTwmiFBA8yl9
	 U9xI+AHtUUBbjUEIg4fVP5iiylO3kBpZgooCjMwYSnjzWulbZYhLgVRPhlOJFHgBu4pG6
	 sgCtPxpiNuQVunA01tYnOdm69UpLUaig4roSdBrHgKKjc7/6mGAO/J2vYOGS905fkS7h4
	 nihVkAd+vpbCCBHOzdDAJQYbZJnBjTIDTXL9UqB764p3Oe2rjnWTEDy2IT4H4cBRLD/tc
	 5BY7tfHEkbwhbr5fxnjqxzZIn9+LWaa92SqWMwRyzzdF4MdJL7xXoWVWD57d4Lk8hNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SyjjKlQUakWjRcqbfkBssujwOKX1++iwdRv0QjvJaE4=;
	b=mWbVk4oVircRTmy+yEpV/jugCvuj9lYAZsk79qyp2Q9VoHdISU3eHzAg9RZ6DrVNbcrW
	 N44F0IXUNBpNb7L5NM6lhThiyIn6zg8ze0qQtwjHwa4rLdHVz4fobv342moDzlpGfVc/S
	 A+KqALSAklwIoIpc7vVn/KMd6aM6x9tef5h5yP5aEPV++82ujKx03HYxa88A28f2W9mau
	 Ji+hQvNu/qRUCz0QiCl9taIsZoRZSar82FXmejqVBJTHD9Lgcf9Faa/5DWn5G9I1ajqLm
	 1p+zraaaeplYI9YTRYhUuuEhAcRRqW2uDFs6GZljtGmsmOk5xGThrK2fiyeBbMkOxhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckbuqL8L;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D1F606A33E
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 21:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D1F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckbuqL8L
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1373268c88.0
        for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 13:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368461; x=1797973261; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SyjjKlQUakWjRcqbfkBssujwOKX1++iwdRv0QjvJaE4=;
        b=ckbuqL8L4YeCOyRdIAFJ20eZi0ke2x+LT4aASg5PRUVMIXPfcD0V8oRLVLCh/ga01+
         1LDEw/TYObMXqoQEldNhlM4WdvmnvPOZtDHDFGRn7Cm8o5gKwwCqspcF7Gw8cL9WDUOi
         HGc+i+DOimIY4XhSAerjUcwWV31ADSQVWk8PpH4cEhQJfCqGbAKFRt99rNJ8VZIZl1kr
         Xj3rrkvboEA9PQybBcTWVt2Nqyv/32qyv8xQL6BIHqM5IZ3QWdf1mJAGltF9AIoLvxlj
         /2u7BXhzGUzeRLiUxcjZZeiNhfilafRlOC0HifGGS/40j7mrhX7FyYNoFAZc80DEUy/0
         ZtDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368461; x=1797973261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyjjKlQUakWjRcqbfkBssujwOKX1++iwdRv0QjvJaE4=;
        b=NwobKW84yrSU6x69T7aRxRZzipvNYyE1/hpHZRwK8mLiOLEebcvGvioxH8IhNd2cZu
         rcE8FcX4xIiOWAhm745VZmLz3vHN5MtCXChjGTucvqk+8tIb8jDnYFOUFwh1M5uht2ht
         Ll9Ymj2bGiZUf62F9akbdJfP74daKSHXsZt3b2f3iDfD+NLJUzQ3xN9sdsNlFwyjT+0j
         XsP32KqIgCfh9w4qGcl+U5mMOgDU3TNtGle/ygOeYwMJRkJHMtjOQduE/4J/xNkzXN1F
         xV2YDvBMGSMk0kp0Qjb1NDxP3dR+BADn89Pk5k0eYAfrvlULzGpqc1RqEoZYNjcKRRnr
         xyAQ==
X-Forwarded-Encrypted: i=1; AL+hErG3nAq4vyjp5vXpd9JRofpDswAcEF3pu+4mQSlLZOfdE5IcZzms1qeqVt43mObeT5V/VsT4@lists.linux.dev
X-Gm-Message-State: AB4q+uGc9YcBlJMGobGPwvvtEULPLrkGUZqkb1eI/jhxcrxYMcHdoOZ7
	Tlb23EHOgWKLV/QHK8PRn/lt0Cx6rwILVmup5c4Lq9968Bg/W9bJRdC4j9KEehJz
X-Gm-Gg: AZFdTZdSssZlesW7YCHF+4no8bDsuI2T/gsjykWDI/OZK/5jBzrpW+AlOT7VQAfS2Kb
	Dv7hZam4HGZ+oXvhhR9qioCtK6PZBiPTQiW99G/3Y7nPWVldofjXLJv0rnB8P5VNpXbheP9tqqy
	GhvAmp8oVkyI7woXSU3k8qzrCV4srhG1/hIYLxAjRJxU8DucYKq99nX2cEym8JyT16uiG72t5n+
	uE7pS4RN8j378BKkXwlIhDvCTZ0f+Q64PsVGkVCBimKklQPvVCdYQZyHkVydmtUsmtbz/AAIefL
	/plwOVyIuy4ILlrWT1fUOv9zM3Rl8qBEfYwnz0tcfhmv5X5YoJL6iTNfH/anuIEY797dZ02mJ6o
	KeAABbIthzmzTuuU5y3GlfKd8qhXzD9MAdt6IC9HMkFudWb+xBFEFVGtubKJqGxRRPc36NkDI26
	igJrDeDZRXm8m8KrI6+VVuAupN8iYDVp/9Lve7HmdYo053XBonDpA1zTC1U/NyifcPK2rqahCzo
	3KTzI0scZWac3gsnY8co9FmwOUH5UAtuwRWbu8GLnmEzmahIxN/SeGU6FksFwh1YaJohMLalENY
	csOHlHhvmqg9nv+RdIaGttEcTtKFKaU6seMXzbqGDIM52FIwY3hZspBgwTyuypq+y6laceXRise
	TBY9+v9Gn2HIxPRqWjhQa41sgFbe4O/4goP6xpw==
X-Received: by 2002:a05:7300:f691:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38a53be53a2mr903769eec.0.1797368460672;
        Tue, 15 Dec 2026 13:01:00 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1892573eec.19.2026.12.15.13.00.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:01:00 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: DaeMyung Kang <charsyam@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] ntfs: apply the mount options of a remount
Date: Tue, 15 Dec 2026 13:00:57 -0800
Message-Id: <20261215210057.38494-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

A remount parses its options into a new struct ntfs_volume, which
ntfs_reconfigure() never reads.  So a remount accepts every option and
applies none of them:

  # mount -t ntfs /dev/vda /mnt
  # mount -o remount,uid=1000,windows_names /dev/vda /mnt
  # grep -c 'uid=1000.*windows_names' /proc/mounts
  0
  # touch /mnt/PRN
  # ls /mnt
  PRN

Record which options a remount names and copy those to the volume at
the end of ntfs_reconfigure().  The other options keep their value.
uid, gid and the masks then apply to the inodes that are read after
the remount.

The character set and the case sensitivity cannot change while the
volume is mounted.  Accept them with the value in use, which mount(8)
passes on every remount, and refuse another value, as
streams_interface and mft_zone_multiplier do.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: apply only the options that the remount names, as ext4 does. v1
copied the options of the volume into the context when it was created
and installed all of them, so a context made with fspick() before
another remount undid that remount (found by DaeMyung Kang).
v1: https://lore.kernel.org/r/20261214223409.44282-1-evanfengff@gmail.com

On ntfs-next (edf49e2d1190). Tested in QEMU (arm64) as v1 was, with the
same results, and with the case of the review for 15 options: the
option of the other remount stays (with v1 it was lost). Also on a
kernel with KASAN and lockdep: no report.
Found and written with the help of an AI coding assistant.

 fs/ntfs/super.c  | 70 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/volume.h |  2 ++
 2 files changed, 72 insertions(+)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 1e60d68e376d..f482a492c655 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -168,6 +168,14 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		break;
 	case Opt_nls:
 	case Opt_charset:
+		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+			if (!strcmp(param->string,
+				    NTFS_SB(fc->root->d_sb)->nls_map->charset))
+				break;
+			ntfs_warning(fc->root->d_sb,
+				     "Cannot change iocharset on remount.");
+			return -EINVAL;
+		}
 		if (vol->nls_map)
 			unload_nls(vol->nls_map);
 		vol->nls_map = load_nls(param->string);
@@ -292,19 +300,70 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		return -EINVAL;
 	}
 
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		__set_bit(opt, &vol->remount_opts);
 	return 0;
 }
 
+static const struct {
+	u8 opt;
+	u8 flag;
+} ntfs_flag_options[] = {
+	{ Opt_show_sys_files, NV_ShowSystemFiles },
+	{ Opt_show_meta, NV_ShowSystemFiles },
+	{ Opt_sys_immutable, NV_SysImmutable },
+	{ Opt_nohidden, NV_ShowHiddenFiles },
+	{ Opt_hide_dot_files, NV_HideDotFiles },
+	{ Opt_check_windows_names, NV_CheckWindowsNames },
+	{ Opt_discard, NV_Discard },
+	{ Opt_disable_sparse, NV_DisableSparse },
+	{ Opt_native_symlink, NV_NativeSymlinkRel },
+	{ Opt_symlink, NV_SymlinkNative },
+};
+
+static void ntfs_apply_options(struct ntfs_volume *vol,
+			       const struct ntfs_volume *new)
+{
+	unsigned long opts = new->remount_opts;
+	int i;
+
+	if (opts & BIT(Opt_uid))
+		vol->uid = new->uid;
+	if (opts & BIT(Opt_gid))
+		vol->gid = new->gid;
+	if (opts & (BIT(Opt_umask) | BIT(Opt_fmask)))
+		vol->fmask = new->fmask;
+	if (opts & (BIT(Opt_umask) | BIT(Opt_dmask)))
+		vol->dmask = new->dmask;
+	if (opts & BIT(Opt_errors))
+		vol->on_errors = new->on_errors;
+	if (opts & BIT(Opt_preallocated_size))
+		vol->preallocated_size = new->preallocated_size;
+	for (i = 0; i < ARRAY_SIZE(ntfs_flag_options); i++) {
+		if (opts & BIT(ntfs_flag_options[i].opt))
+			assign_bit(ntfs_flag_options[i].flag, &vol->flags,
+				   test_bit(ntfs_flag_options[i].flag,
+					    &new->flags));
+	}
+}
+
 static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
 
 static int ntfs_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
 	struct ntfs_volume *vol = NTFS_SB(sb);
+	struct ntfs_volume *new = fc->s_fs_info;
 	int err;
 
 	ntfs_debug("Entering with remount");
 
+	if (new->remount_opts & (BIT(Opt_case_sensitive) | BIT(Opt_nocase)) &&
+	    NVolCaseSensitive(new) != NVolCaseSensitive(vol)) {
+		ntfs_warning(sb, "Cannot change case sensitivity on remount.");
+		return -EINVAL;
+	}
+
 	err = sync_filesystem(sb);
 	if (err) {
 		ntfs_warning(sb, "Failed to sync the filesystem.");
@@ -415,6 +474,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
 		}
 	}
 
+	ntfs_apply_options(vol, new);
+	if (fc->sb_flags & SB_POSIXACL)
+		sb->s_flags |= SB_POSIXACL;
+	if (NVolDisableSparse(vol))
+		vol->preallocated_size = 0;
+	if (NVolDiscard(vol) && !bdev_max_discard_sectors(sb->s_bdev)) {
+		ntfs_warning(sb,
+			"Discard requested but device does not support discard.  Discard disabled.");
+		NVolClearDiscard(vol);
+	}
+
 	ntfs_debug("Done.");
 	return 0;
 }
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9cd9..6374c0b37820 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -93,6 +93,7 @@
  * @lcn_empty_bits_per_page: Number of empty bits per page in the LCN bitmap.
  * @precalc_work: Work structure for background pre-calculation tasks.
  * @preallocated_size: reallocation size (in bytes).
+ * @remount_opts: Options named by a remount, one bit for each Opt_* value.
  */
 struct ntfs_volume {
 	struct super_block *sb;
@@ -167,6 +168,7 @@ struct ntfs_volume {
 	unsigned int *lcn_empty_bits_per_page;
 	struct work_struct precalc_work;
 	loff_t preallocated_size;
+	unsigned long remount_opts;
 };
 
 /*

base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648
-- 
2.39.3 (Apple Git-146)

