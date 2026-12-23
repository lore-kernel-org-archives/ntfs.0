Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048751;
	b=GVafcK380F0vWJn1y69UO+v05BxoSAp7vPa1DRfdImNhtpXAVoCTeOvsBHlUmGkOzSUC
	 24b7jDrC2v4awWD2DM3IAu43WaRdKHmrtYKOZkTTT+MjaDXhRQwHClsT4uahgfCaz6jP0
	 bRzWbVlSafLYsGJgcrAn7xVA3Ktk+y2AJuwCt7VeoqByZ7+saEbLxe5MZlBt1PwVzClzJ
	 53D0caTqO5sCUG0qzDGasLqdRyFZZtvc3W/D2YzsN/aZhxawIOXMzNNCbvc9WXvnGTVEI
	 xykh9s3ZMbqFR6xfW7BcjYJNa8IbfTS6XEkap7TLDayqGwDSbJeFY0aJDLlwwPGly1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+U+Di0FLgOZrgVaa8uG6/ChDzp6onF2RjzAjfbwSRI=;
	b=ipKtu88yspH0CMCsY7IU43kX/gqTH7Au1NdLUf/MYoPxpEWC5up+WvLy7A1tFVGmVYPx
	 7m9kC0Osiks7DGPiwnwRXvV4ncmhsicSWRjBctQIaHlOlQJhneNZ+AUMYhWVWusaPcsGN
	 xPS4EtrvGB+0qtRW1iKGYPaH5Kkoguoglhsin66ukyPeHzlen+UMnTwBX4qu006RM1Ldl
	 tYqS6IjU2guOqMUmFMEqs1e+om97im0teRauhgNuBWWu7kAzeIEzqLMoGab1lOwn6KRp9
	 x1oT3mQk6PgSb4MeZFhEKqlrTepdOYU6qFxzqRq/1ZaA5p3tB1PF6C6yURFLCjJxzog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+9cIGpn;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F16606A33B
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F16606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+9cIGpn
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2851697c88.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 09:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048750; x=1798653550; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+U+Di0FLgOZrgVaa8uG6/ChDzp6onF2RjzAjfbwSRI=;
        b=v+9cIGpnnuQkkowo7vNriRMIpX4KTz/zwGkMJB1CLoaEDckSQ+jl8jHzKvii5eJDNt
         EXAcOothxBi5x29SKM6rRqyYiGmzApJAI++ib73MRpcu7FsQW2epPtx2K5hH4b3ISnRV
         5iZ80ea6741VPIoHJ9FH9uINONYb1tzfi/QOTlplvfvlAyvxlBrEXXkrGxTsURGl5XBt
         zhmz16IHJwCwKWDPBAkA517ek6wxPQXwLySHL1iKOhbtIO/BoUBmD/yYQS2x6P6fp+xE
         oABvz6ZbNFUPzYE1XIcZq80kwoLeGzGuo5deUqR7mWul/SQ7eFmlYu6mDai+GrUGbwVm
         7V7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048750; x=1798653550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+U+Di0FLgOZrgVaa8uG6/ChDzp6onF2RjzAjfbwSRI=;
        b=VAFlOGjcYYo5Jzo4wE2KZb0QO0Nzzw9tS3oOfnjxsu4KZI53t0H5sG5OhaiKwBH9j9
         yi7T5qtqJIdGLguhWN5LawXEu0WQWu5JgjqctXK7x2Bx7tiBSPiw/MyO1kR0QIyN0KFB
         LifVYlR3xDmD4uu6aZ6V1ccILSk4vcTj3A0FlSNmZssi8s3SaCSV/nbHjGwuI4Bb/BBB
         n7RK4OH6A1/N4KWPsKHbtAp/raKHDbtr1P5yn/5Wa7iVbUYadtsDJHuyxZvS4qxsc1cu
         AAUt9NDNY7I8LYc9lRJIZ/mU58dqarSpLCw+UWduK6P9ckMEbo6P2qBNkpscfaMT0yg/
         x/aA==
X-Forwarded-Encrypted: i=1; AL+hErG+PzfkKI9MfmHAJKFKuvagg12/Yyc83WRbpIXkR9v3MyJnimgqmTPF8/LFqQ/fjVrDXY9S@lists.linux.dev
X-Gm-Message-State: AB4q+uHDHLV6s4HXlGAxL7Pg6rbj+4PI482Yz5XG6nr1hlKhTZFTjf00
	15ziH5XngAY/RiKSZ5AhcHTZUv0wsISGXFWZ1IMnYplsoBA/7JGjHCUj
X-Gm-Gg: AZFdTZfeaJIkRYR86Vvp5mDAOo2TcT/wQ3DO4BbozsXVxFoLDXQkXW2VIfuBkhWHNhQ
	2O7elCoZcK76B6zgCUzT3llOx72bIdiQYVTp2kbpDyDVPw4TjNB4dyTYa34Rrq8xSnQibqctf5x
	I1l7DD252IRwU/FFornrO88xaiMUG26W5OKbxGBu5QHWOTgXFftb3UuMATnreqsUSgEAsgRM+QZ
	iQ5fxae4TIZ8DDVEDnpvWiV2bvEoHlLQC9ie5hMSYVZVqWGu2yVbF4Ab/nF5FGIGVr7g6QgSDzg
	UM0/UOg1WN2sJoAcdLPIEZtOXmF01Ou2yYNTpHJtOK4WSgYNqkMDUuni+m5KpbzC8AKVExPJDMw
	8qzGiYfh+NoQE/457KMNpUU+njqzsAp7lJK3+FzudTcYGySPgYqzq34co8wLIazOmFIVhA5Ca5M
	FMA6BFkP2VkvuAY6csCI7Xs3yTIdWqxPm+e/JIpO6xR8PlrkFm74MvAj1JKztV/HeBHGHUap4Cj
	oTKWCVjaoAw1ShcnGsYg7zs1ngLCocXjr/s9FqbYb8gXmTB50OAc6wfL+KeK9wtQpliBDSbMGrE
	5xFRectRoUOOhIOgKQHDd0Aed4iiFrHXA/IpZJzFdn5yJUGjDBzn96cejLcm0dI9lxyAUpi4GBY
	DfDYG7cnY60mxl2Q=
X-Received: by 2002:a05:7022:b162:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1c9ba353ef4mr5092623c88.29.1798048749720;
        Wed, 23 Dec 2026 09:59:09 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41783933c88.12.2026.12.23.09.59.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:09 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ntfs: validate index END entries and node VCNs
Date: Thu, 24 Dec 2026 01:59:05 +0800
Message-ID: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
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

Malformed index entries can have the INDEX_ENTRY_END flag without
INDEX_ENTRY_NODE, or lack a valid child VCN.  Index validation breaks
out as soon as it sees an END entry, and the removal and reparent paths
then read or write a VCN through such entries, which can read or
overwrite adjacent index record bytes.

Require END entries in internal index blocks to carry a child pointer,
and validate the node flag and VCN before using an entry as a node in
ntfs_ih_reparent_end() and ntfs_index_rm_node().

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ntfs/index.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..98916dd 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -303,6 +303,21 @@ static int ntfs_index_entry_vcn_inconsistent(const struct ntfs_volume *vol,
 	return 0;
 }
 
+static int ntfs_ie_vcn_check(struct ntfs_index_context *icx,
+			     struct index_entry *ie)
+{
+	if (!(ie->flags & INDEX_ENTRY_NODE)) {
+		ntfs_error(icx->idx_ni->vol->sb,
+			   "Index entry has no node flag in inode %llu.",
+			   (unsigned long long)icx->idx_ni->mft_no);
+		return -EIO;
+	}
+
+	return ntfs_index_entry_vcn_inconsistent(icx->idx_ni->vol, ie,
+						icx->vcn_size_bits,
+						icx->idx_ni->mft_no);
+}
+
 static struct index_entry *ntfs_ie_get_first(struct index_header *ih)
 {
 	return (struct index_entry *)((u8 *)ih + le32_to_cpu(ih->entries_offset));
@@ -404,8 +419,16 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
 						      vcn_size_bits, inum))
 			return -EIO;
 
-		if (ntfs_ie_end(ie))
+		if (ntfs_ie_end(ie)) {
+			if ((ih->flags & NODE_MASK) == INDEX_NODE &&
+			    !(ie->flags & INDEX_ENTRY_NODE)) {
+				ntfs_error(vol->sb,
+					   "Index end entry without node flag in inode %llu.",
+					   (unsigned long long)inum);
+				return -EIO;
+			}
 			break;
+		}
 
 		if (!ie->key_length)
 			return -EIO;
@@ -1965,6 +1988,8 @@ static int ntfs_ih_reparent_end(struct ntfs_index_context *icx, struct index_hea
 	ie_prev = ntfs_ie_prev(ih, ie);
 	if (!ie_prev)
 		return -EIO;
+	if (ntfs_ie_vcn_check(icx, ie) || ntfs_ie_vcn_check(icx, ie_prev))
+		return -EIO;
 	ntfs_ie_set_vcn(ie, ntfs_ie_get_vcn(ie_prev));
 
 	return ntfs_ih_takeout(icx, ih, ie_prev, ib);
@@ -2035,6 +2060,11 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 
 	ntfs_debug("Entering\n");
 
+	if (ntfs_ie_vcn_check(icx, entry)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (!icx->ia_ni) {
 		icx->ia_ni = ntfs_ia_open(icx, icx->idx_ni);
 		if (!icx->ia_ni)
@@ -2049,6 +2079,10 @@ static int ntfs_index_rm_node(struct ntfs_index_context *icx)
 	entry_pos = icx->parent_pos[icx->pindex]++;
 	pindex = icx->pindex;
 descend:
+	if (ntfs_ie_vcn_check(icx, ie_succ)) {
+		ret = -EIO;
+		goto out;
+	}
 	vcn = ntfs_ie_get_vcn(ie_succ);
 	ret = ntfs_ib_read(icx, vcn, ib);
 	if (ret)
-- 
2.50.1 (Apple Git-155)

