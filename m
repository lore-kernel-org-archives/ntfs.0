Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655011;
	b=EuNMuKhFy4PKFKoEVNkpKnIZ45h7Xezggfy1Jg0Kn1JTddRj4RqRy1AumFlPBVKFof0W
	 EEwBJ8v9BGjDZVpPk6lbKltRSAWn5kqHTebRm8Satji7y/qaAwtopBLwfI5/5APhb1iNj
	 Wx+V++gwj48lw2z/jGzbifl8i92A9IfW7T3ykqLdZFUZFMsxEdaxQfY6Dfb/D5lVer5Kn
	 R9uQHjhfNKFlARY2PrthR/s84RkgfbJFU+VXbpopxaUjHX6YvxDKx1ODecf09uU8UmfSi
	 yOO7orPMe9egwVKjUYohRE781r3KfoTAtmAt0Bl8oCf4AbfevxXorJeyKCyiuSI1HYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AIRwq3r541HJeCx8SyzgOO9LXMdweG+6gyomvPXRDd0=;
	b=A1k+cAOoE2i20XLdaLVfkDIo2dmILWOwpbhZ+ipEEDcHOWhbSGSIVxAAVSiB8AZ45kI4
	 8t/sKoo5tYWO0jdewWnLaeNlyfIEHbr5hhBKa8Ae0BwGplZJVbM/LVHAhz+1yYiRtkGRD
	 uJXVt6GkwEtzGErkdpEsWolz40J63qnrabPAw2qATJDNI1PkwjaP9b6K9VBTP+FYfgDJ8
	 m/QJih1D2Qzwgpgs1HCSPbVwNEC+zP+XJ2bwEoqKM7fP8UQErddiipaJjlmR1mGp9IySb
	 OmUJTykBlGXNX6MQyZ3EeTFSqWea5naHMvH5XU5ardTqK4sRtxBU6mjRO2XCN9BnTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgaylbXv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78B4606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 18:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgaylbXv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so9870260eec.1
        for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 10:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655010; x=1799259810; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIRwq3r541HJeCx8SyzgOO9LXMdweG+6gyomvPXRDd0=;
        b=IgaylbXvXBir8mqiYIH6S7Qzq5aF+i7g6oSQxJfF8+9RSrEZ8xVKbsJa4ujGHJHZUs
         KGhAC48E1NMKBI1yr66N6AKP04iaarohCXQF9q0EU4chkWPrLIftf4JDjSYK/hIKWBkl
         J/gCrOXgwtKiTa6G/8GiMuZQ0e/PwjXZRNQ17iMNXAX1m84J6d65PiBfNFB9dJuAWoJJ
         U1N+Y5o3qpAcscH2cqDoeb4UFPlaV+1a5C4GWMskWqdnzZ10zrHeg4zzW4Tp6YHQ/3tT
         rpI+OYfIsbm/1hT3lC3rcC4vGmy0EN5kX7zRvNY5uHtMdaaZyroN/wJjtJ5krH5EZVBW
         PSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655010; x=1799259810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIRwq3r541HJeCx8SyzgOO9LXMdweG+6gyomvPXRDd0=;
        b=cT0zyDdx4NKAo9/2d7KKcG0aa938oazoNAE1Dfw+s6mO4zgeUdQ/WytGk1cYL8iXkU
         GMLLlsbMnLMlrTw9jlJUhVRfC4Hvx/t0g0hbPvcCorF1zUsZl5RrW8o3Am7o8G7BMVPC
         gXrZ7CJ6esPnIdsRbe903xwhCcOCQieAmojhHUT8MYc76PAk2gexK1BbQvUZRc0Eq1fi
         g5q5ODzefAX+86ltUCkM5QsDjGFpcEdvjlONv1fHI7YQI7za0FQpBlfp8CSzEnbmSk4c
         fL90go2mw/w3IyYJ5GqXKOgLypGLOrPbxc5PjpKZ3rE3zz3moVMaW2F2gcpLqyK/nqnl
         uAAQ==
X-Forwarded-Encrypted: i=1; AL+hErEKMeGWf5gK7BcnaEHYo06mIfJE/Ic5dv4fdzDHyfOtqOECJy5m/bF/kZ/ta7m1sQmvTLUI@lists.linux.dev
X-Gm-Message-State: AB4q+uGXzmYK7gH1vPHEsoOxToYgDCtpcSdaLFdTRVNLUM1xQIphXQPJ
	ynx1fsqhJt/Qh2RUcdbfTq0ZKeYc4tIiMKH0pHyfvP63BE7X1pJFeli4
X-Gm-Gg: AZFdTZcesMjRJdYD0e2R9ib3soScfbWQA8QiEvoaOf+FhXsoUf1FzXvpNJcWxj9Rami
	yfQj7CZBTuX1dUdMlEJHy2ZMlYSkhvTA9iNMOp9jor7jKWIO89UBZ1CwQ6WGgwMxcVwr30ejPfQ
	h28h+9dLEmBEtz6v9641QMP/StDW+MPFsSPwBlaD17N4y2zjFJp6VFCV5RRZhx3Y32Qk43Mawdg
	c7Jd+ujwwyQZZZ5T2ebee4g7HzTbjwL90b3AB0C8BjG6wPmHQBTmMJ/0Ktkm535OCM51k4Iu2/8
	nNP0O13BHmv8iagr285NHDuuf/wX/JCSRbWe4Zbd5LFkzt1v3Nafzqtt/O5I8ZSjdHnqpo7owCp
	vBpTcQ0zVzR1ACLgr9COCRAMDF6ec4EhWjHBI4kYbLAcphFGJw3sjyy4EL3b7HbYE9T6f+3z60v
	YKvmz8GZqiYc8yX/2wxawydTEIIvdD8M89t/upvQl+TImwTnrvYXtGps+oHAgeojwPlYYorWlrj
	b4tGBtJwuYLCSzgtXEfdUTnz472kxfS6kMn/S06mukC0LM7G1ofeonSahM5QeZGzdZ8eGV9VDFV
	kQZ8w/TLylxlYnj+o7C8f39LOBxuq6JQTT+DDjNXSXjTviFZApch3a+ciWWd/78HM0Ld5OS1tf1
	qR87L
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr36999681eec.22.1798655009463;
        Wed, 30 Dec 2026 10:23:29 -0800 (PST)
Received: from localhost.localdomain ([155.69.193.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm75196395eec.28.2026.12.30.10.23.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 10:23:29 -0800 (PST)
From: "Yaoqi Guo (NTU Singapore)" <ianwalls0903@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	zenghongling@kylinos.cn,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: write $Volume again if an error was recorded
Date: Thu, 31 Dec 2026 02:23:25 +0800
Message-ID: <20261230182325.3011-1-ianwalls0903@gmail.com>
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

If a write of the $Volume MFT record fails, VOLUME_IS_DIRTY can stay
clear on disk until the volume is unmounted, although errors were
recorded and the device works again. The unmount even logs

  ntfs: (device dm-0): ntfs_put_super(): Volume has errors.  Leaving
  volume marked dirty.  Run chkdsk.

but the volume is clean on disk and nothing asks for chkdsk.

The first modification sets VOLUME_IS_DIRTY in vol->vol_flags and marks
the record dirty. write_mft_record_nolock() clears the dirty state of
the record before the I/O and does not restore it if the I/O fails. All
later calls of ntfs_sync_volume_dirty_state() find that the in-memory
flags already have the requested value and return without marking the
record dirty, so ntfs_sync_fs(), a remount and ntfs_put_super() have
nothing to write and report success.

Always mark the record dirty when the dirty bit is to be persisted
because of recorded errors. A failed write of the record is always
recorded in NVolErrors(), except for -ENOMEM, where the record is
redirtied. If the new write fails too, the unmount now says so and a
read-only remount fails, which is the intention of
commit 1a3883b3685c ("ntfs: check the dirty-state commit on remount and
unmount").

A forced remount would now return that error as well, and
reconfigure_super() answers it with a WARN(). Ignore a failed commit
there, as it is done for a failed sync. ntfs_commit_volume_flags() has
already printed a message.

On a volume with recorded errors each sync now writes the record and its
copy in $MFTMirr once more. Volumes without errors are not affected.

The bug was found with test programs written by an AI model, and the fix
and this description were written with an AI assistant. Tested in a
virtual machine on x86-64 with KASAN and a device-mapper device whose
writes fail for a while.

Fixes: 521978c4f444 ("ntfs: sync the volume dirty bit with the recorded error state")
Cc: stable@vger.kernel.org
Signed-off-by: Yaoqi Guo (NTU Singapore) <ianwalls0903@gmail.com>
Assisted-by: Claude:claude-opus-5-6
---
Based on ntfs-next. A reproducer is available and is sent to the
maintainers only.

 fs/ntfs/super.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 6d861d171552..479d263d0dcf 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -454,7 +454,8 @@ static int ntfs_reconfigure(struct fs_context *fc)
 		}
 		if (NInoDirty(NTFS_I(vol->vol_ino))) {
 			err = ntfs_commit_volume_flags(vol, false);
-			if (err)
+			/* See above: a forced remount must not fail. */
+			if (err && !(fc->sb_flags & SB_FORCE))
 				return err;
 		}
 	}
@@ -527,7 +528,9 @@ void ntfs_handle_error(struct super_block *sb)
  * evaluated under the same mrec_lock, which orders this against other
  * locked flag updates; the runtime error paths themselves record the flag
  * lock-free, so see ntfs_sync_volume_dirty_state() for the guarantee this
- * provides against them.
+ * provides against them.  The $Volume record is then written again even if
+ * the in-memory flags do not change: an earlier write of the record may have
+ * failed, in which case VOLUME_IS_DIRTY is set in memory but not on disk.
  *
  * Return 0 on success and -errno on error.
  */
@@ -551,7 +554,8 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
 	ntfs_debug("Entering, old flags = 0x%x, new flags = 0x%x.",
 			le16_to_cpu(vol->vol_flags), flags);
 
-	if (le16_to_cpu(vol->vol_flags) == flags)
+	if (le16_to_cpu(vol->vol_flags) == flags &&
+	    !(dirty_if_errors && (flags & le16_to_cpu(VOLUME_IS_DIRTY))))
 		goto done;
 
 	ctx = ntfs_attr_get_search_ctx(ni, NULL);

base-commit: 0ebf6a7cbf44b39745e78639f00b7af63c1d5f21
-- 
2.53.0

