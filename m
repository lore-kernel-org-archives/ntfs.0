Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287654;
	b=R7hw+uHEdhrzYsHxTenIu8+r5w1fcLKXTem7EgNisfeXu3sJEg9Way3weJTnZXHhun+r
	 FK19b6sGzy+i4TheOTeBJKxhkETgvuPISpOBfWdV8dzc8OLOU3GAAvMnRqtCL3DYr/MUV
	 vfI9L0JWZ/z6w9pzWzWt/f+TBny8LQubDDZ23G/m2akIQfpRtJxngPcRuOwG0BhDDFcT/
	 Rh7mtX8OEnkIRYoj9JQqqTj9lvPUpRoKI/7jQ+Flu3VjKKyGkuDsbS1dE7P7hZEDvdiac
	 hD7gmcX89eYhqqKuQgKhUMIJPKsI3xv5mGhxp1Gzz/54ZX7aAJARo5tmbdPOiDvkkcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g65JPte2tYV5urn5M6pIgWRTzdNy4SoNKE4/xBF/SfQ=;
	b=WTVQ00FR44q8lL/xXr8eQtpbmDjT7AXrCcLzs4JK6DNdXXmiqdywnioNgDbFhpnO1eXD
	 xOgZtxUC/0A0P7by08aTEij52di6L5tUHHtTuFmBB8cqfJ0iDGHUloZyS/3yNH0nmH6yv
	 usFTIGnKcj8j/dUPQI/CGqL5XsCxQ4F+SEMyjGxkbssedKo3iv5RdNXyOJp88VC/sMgwf
	 6kNVCKFOcMyxRMAnUhdPhi75KTGBlCgSIqY8XzyPa43AXCReRxU6RyOutoGX98BBZCd/Y
	 tvaFTrHLNtn4Pa16FAlxf3LSxWSesQppwO7xWGiNjgegBt309x96Ff3xuOBNbpKBnNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9M4pic1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704BC606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 22:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9M4pic1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso139122eec.0
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 14:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287653; x=1797892453; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g65JPte2tYV5urn5M6pIgWRTzdNy4SoNKE4/xBF/SfQ=;
        b=L9M4pic1XySAnwhL1pnBOMlrRwDuDJgb/FGmKMoB6dqtYs8xqoKlFnyZkMYzKe3Flb
         Z81eRtThrc+WdhLHMPF6mq9Q5RKE1H+3Gn02FxtqmY5qziib/xWZ93IejUl3lKRQ7+/n
         TyT/tX21C2sr0XxOhQAj0EWPKD23OlNYKLf2jey8JUYG+qrNvVVaCUjkSyWTpZnC/xzg
         it1puQfGIoQBQf6UWE5dCjfOX7h6Pzwn1sgBFn8w9m5VMmrltyBUXt3bM0Lz4PQqLM6X
         LLgEUcACaTp4iPw7QNMAr+W2bs5sws2/GnqzVQAsf1w1ZBwyczRtSUH8XzpYlt+KEDgL
         yNYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287653; x=1797892453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g65JPte2tYV5urn5M6pIgWRTzdNy4SoNKE4/xBF/SfQ=;
        b=ahplmAzXt/6vS9pMYOy6jG8M2R3bZmScm5+S8phKe7sPjyIXB/gTRfDa8JVT8Gh46G
         VZrsMQbowRv+nvXdL+QC2WqVW3kJReWSN8SobzVtkNx3FRTUlmthc5T6sbmE/wVZ6dzA
         Er9wM8StW7YPVPg/mrXSHwTjLuxDxHyBx2m+IXAcO+BCPa2nbQbInC0OLn0Uogrt6zAT
         fQXExsg24LDuwkQehLZs33to0hOWP40pJmgVu4ggjLLR8eXcllKPYHC+h0bwJZ9S3qlx
         MfDxFcf0NFi0mixuuWZ+7pj9Azrc6HnXJaqX75sybtJJzOSeVrUSRsU2VFi/bl7z9wCS
         HE5Q==
X-Forwarded-Encrypted: i=1; AL+hErERaQFSYtzg7Y/5n0h7WRAdJu9knbzMF/bnf3lfjPmOazFMYqrY5YxY4dfK96NB4qrixPI6@lists.linux.dev
X-Gm-Message-State: AB4q+uGz4sWKIBcGPt508HfXUbY38lDiLCuD2pfmJZ+opBQk9A29HNcf
	SshJeB5DaavRiu2k5qMkCGoVFU+HNa97JIBKFm8OnuWmrVGjM28DL8lk
X-Gm-Gg: AZFdTZc5khEme0ia/wmFPEeF6/fqtiKhge0ErHcx7GhgfbTWDn2wtwLMxya2eFpx5z5
	LPLEVNcKBLYDWFfMxLM2hBSmo/De31cjzKqC4PzTcSbs4HIge/UFBANlOALlQNiDC6No4VyOElG
	OIsZb5LbpgvUftm9Sdr18rgyUx4MAxAz0crz6PT9Ht4zX8CFVyvrsPbZYl9EbZiBsMzn3e7MSxX
	RtcBozNrD+d/OOjQVTZu+qIBAo0X5SFmM92JJ8W4mR9/WPjNaLFZDCee+krk42Ba7sV3eNm1N/u
	Ni5oo2lmX6b2+q9wLrPIXoAXqF9SB3CGXTIljfC7LfqI83z323gBp51OC3zGSOZd7PILjm5dK5H
	y0KUcVvc1F6fu0rjIWUaVOndS5dnExJC/gnBM1Qcj/W85/MazNiK3L3/psZyALH6w2Gqsk/qQgq
	ng3irDSsTbLfvvbMRXKkxk924UWBEAgYJn5JiN7OJ896lg+M8uo33mS0ck5e0ehDo1+yN9WRkFE
	/d/sx1M+/RWPXA9hhy7yopoHkybS3Hzhx/2Vf62oiFHEMnKw2fML2J5obm9s2M5DSXuNfjUOpH2
	TPyAJe+YsuQg9u7BPKpw+FXfnd7PV1Zb3XGYXtbkQQcwqbmjkGaxaVNw/b/11aCnchRV9PPjMrs
	39nXbWfWi265j4J2jWNfS6f0SzY0U2t8vlYHTwQ==
X-Received: by 2002:a05:7300:4350:b0:387:4d80:eebf with SMTP id 5a478bee46e88-389fc804ef9mr9830401eec.5.1797287653411;
        Mon, 14 Dec 2026 14:34:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm31182257eec.28.2026.12.14.14.34.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 14:34:12 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	DaeMyung Kang <charsyam@gmail.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: apply the mount options of a remount
Date: Mon, 14 Dec 2026 14:34:09 -0800
Message-Id: <20261214223409.44282-1-evanfengff@gmail.com>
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

Start the context of a remount from the options of the mounted volume
and copy the parsed options to the volume at the end of
ntfs_reconfigure().  uid, gid and the masks then apply to the inodes
that are read after the remount.

The character set and the case sensitivity cannot change while the
volume is mounted.  Accept them with the value in use, which mount(8)
passes on every remount, and refuse another value, as
streams_interface and mft_zone_multiplier do.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64) on a volume made by
mkntfs. Before: of 62 option cases, 40 were accepted by a remount and
not applied. After: the options are applied, shown in /proc/mounts and
take effect (owner and mode of a file without stored Linux metadata,
system files in listings, the windows_names check, discards on
truncate, allocation of holes, setfacl after remount,acl); 6 cases are
refused on purpose (iocharset, nocase, streams_interface). A remount
without options and "mount -o remount,ro <dir>", which passes all
printed options, keep every option. A refused remount changes nothing.
Remounts in a loop while three processes use the volume, and all of
the above on a kernel with KASAN and lockdep: no report.
Inodes that are in memory, the root directory among them, keep their
owner and mode until they are read again; ntfs3 behaves the same way.
Found and written with the help of an AI coding assistant.

 fs/ntfs/super.c | 50 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index c091825e2c70..dd0bb7fcc3ef 100644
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
@@ -295,6 +303,30 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 	return 0;
 }
 
+static const unsigned int ntfs_option_flags[] = {
+	NV_ShowSystemFiles, NV_CaseSensitive, NV_SysImmutable,
+	NV_ShowHiddenFiles, NV_HideDotFiles, NV_CheckWindowsNames, NV_Discard,
+	NV_DisableSparse, NV_NativeSymlinkRel, NV_SymlinkNative,
+	NV_StreamsWindows,
+};
+
+static void ntfs_copy_options(struct ntfs_volume *to,
+			      const struct ntfs_volume *from)
+{
+	int i;
+
+	to->uid = from->uid;
+	to->gid = from->gid;
+	to->fmask = from->fmask;
+	to->dmask = from->dmask;
+	to->on_errors = from->on_errors;
+	to->mft_zone_multiplier = from->mft_zone_multiplier;
+	to->preallocated_size = from->preallocated_size;
+	for (i = 0; i < ARRAY_SIZE(ntfs_option_flags); i++)
+		assign_bit(ntfs_option_flags[i], &to->flags,
+			   test_bit(ntfs_option_flags[i], &from->flags));
+}
+
 static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
 
 static int ntfs_reconfigure(struct fs_context *fc)
@@ -305,6 +337,11 @@ static int ntfs_reconfigure(struct fs_context *fc)
 
 	ntfs_debug("Entering with remount");
 
+	if (NVolCaseSensitive(fc->s_fs_info) != NVolCaseSensitive(vol)) {
+		ntfs_warning(sb, "Cannot change case sensitivity on remount.");
+		return -EINVAL;
+	}
+
 	err = sync_filesystem(sb);
 	if (err) {
 		ntfs_warning(sb, "Failed to sync the filesystem.");
@@ -415,6 +452,17 @@ static int ntfs_reconfigure(struct fs_context *fc)
 		}
 	}
 
+	ntfs_copy_options(vol, fc->s_fs_info);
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
@@ -3008,6 +3056,8 @@ static int ntfs_init_fs_context(struct fs_context *fc)
 
 	NVolSetShowHiddenFiles(vol);
 	NVolSetCaseSensitive(vol);
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		ntfs_copy_options(vol, NTFS_SB(fc->root->d_sb));
 	init_rwsem(&vol->mftbmp_lock);
 	init_rwsem(&vol->lcnbmp_lock);
 	mutex_init(&vol->volume_label_lock);

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

