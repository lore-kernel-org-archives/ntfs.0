Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045303;
	b=B6u+QqJsDnh1uThJYMN0qqvO5L6zntOzQXbwbrdxivbGi98TdcH7AUItrKb09Pmj8XJq
	 XAucabww0erjuMn5tfPF9czdl0JhuYgBjwpZqmI4HfoVVu+V3anEZ1UAeC2pB423crZOv
	 J337FiO+GjOY9ozOdVAL12l5m4cfxlGRwQ+szuvKNPw+CywY121HE+6gy1nolLpY/NFLD
	 uhGvKMsOMBk/QCye1paCFt6tj/4/CSR5+uJE2m5ZJh2/ww+Ab6hgUo601JTMqkhS5y9JR
	 rFNwZUQsSBpxxNa7Ifz38cljVDtJT1GY8lblZgTVlR4UKRv9Z3N3LlGGMZDJIIxP+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
	b=CG1F0HjGAveq7JP8rLBYFOgAdsu54LBo1a/S1TzpMhreEn1ImMt10n9LI7ClUA2clIIh
	 F+hP9NI8YyrOH/Y/p36OIeQluLurtq4IzDRv2PGRWtBFLelosqfR+RGSWNKgXUC2yWGim
	 /oF+2XiItg5BCvUs0fPIywJz3c4JtCRCUvgLFiWgxx22lyk43+DKEPEnp3NgxqL3/Anob
	 d0viO+H3O/hLOFP/UAccgH32UqAanGeQu4w2sSyzbPQkVfOY8yK2XPsujcce88zvhSie8
	 Q9P2MwjRAVLD5z+4jV8SiHlR4jl9kPZqhii+Epeb/ABk/cBQGvy7dWRWSFp8diOeQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OG9xAwyk;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8734606A336
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 17:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8734606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OG9xAwyk
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2875777c88.1
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 09:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045302; x=1798650102; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
        b=OG9xAwykZ/czh/z2vd8k/y0sLQbBTty8xcc4uciIHNTRTm/E+XY0NQhZkxlJdqwb2f
         xN8C8E8UwVQPrFSqfW3WKEikf0mqtOO3LCY7ysT+Urik3+a66wsjpln/Rf7nbQZ34Jwh
         rxg+HJ+wkdrxppsR2XI1ysG3SraL4Iso9xuPNi6lEBSyl9cRGojgO/y+JTqNnhcdRInf
         B1qPNOMbHATeg3IGV80T+bVIreTbnVHwrXfw80Pjt33LMrGSYdLOTvw/3nqlngo8/1vQ
         xCEPrL4KsQXvgbbPz8TbZOPbpe6BJ7Nzj5gOYUuIBwyUoHeQwXlE2sFWsNHkzfq0T9q2
         qzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045302; x=1798650102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vci/i9mzfzGXaylfKI5PbHAc65TTX2KlCs/pvNbIfKg=;
        b=QEPuB+Yybw/fJgjT5tG8cdjqxFos2HveCEZVnyeMmAaaRGdmFjEIbYTZqTUoNhcxBl
         yl7CRlnKOa40sxQLJD/c1vUvdclnELx8QibNrvHaLJwIsqZUGeDz5QDQVQajuRCGYRVi
         OLlFVU7U1PK2Ffx56Fvymt7kiqHtaTjaViR+vEAoy3+rxtBBxH5VXHPYggVwNpjUbfCh
         IXWIxjp8nBSNBt1JHSu6LyeCKhonMA1NX2/CcM87anP/rrQLbCTDCPHLxz/jN8vFqp36
         ivdNjY7L1LKkrSgWKiR8QaV8dpiXDMsmLzKUZpw1IbO+aF5DcHHVpH3C3LXYl4bCZCHt
         ikCA==
X-Forwarded-Encrypted: i=1; AL+hErFHjlT/SxFWRFtfasknO1e7Zk0itwGt+kTeILYNLDCy0IE6owJv675cr+CNtTaSzF3gSu+i@lists.linux.dev
X-Gm-Message-State: AB4q+uGxbU1uUGNONOgR7g6SuJWFjhG63mX1VAJvbqKxMMzLjwXlb0et
	cBax86IZFOaVCoPmfyuNApAf9gkI9VGHOCMmCgU6lFyEwUqWATxWICVmhK7m9J84Wx0k92mA
X-Gm-Gg: AZFdTZf6UqXS+xYeH8BkNXtHTJ6OXdpH570gYWxoMClWOfGhOYz+1g9Nw+XcphpEgjo
	FABsbRsA238TAKpfaBPka3dYDRto+98pNdHaiOZmuOPeuQIDN3Di/ANX7s1EaGnD3/Cy8LejjE4
	ka72vM+u9+zqsTGJAnYDtpTRtDxWto/GcsjilTB1aM1ZpZufCDQiN65WJ/S8h0v8sgVEYyyCQmd
	TRmrxJy30hnacjBqmiz7qAN0SxsttIwMNz331UY4DxGVsZgAuGCUO11Yqb3ERbW3kvZW95fFGhp
	L7/6TokIX1c7S7i1g97R1BAdqjHgfG4UK2JnM0Qh9ro9IAkRWub8GDXOuI7k74aX0aejyxdAgQj
	+G84XJUKtM/1qDug+KpjQdkA3P3VT1yNoml8tqoaHpoH4dFshllpmBqZAUDZXtCenYS85818KI3
	A6+wkDLm1qCe4O3BxFspfpVlmVvyrGcuy5Gt6CZj4Ql1NUGXjt/ljkq93gmJz5RCvq+9RR7rffO
	QwZ6MrlMEnARJqH0vVcWScH27yxp6c4iB0FxUNX41d+oYwbLHUIQMiCxtB+W7hUXj4SIgB6bxuP
	eY6gL4KrqZuJa3Pe+w9+p5pzTbga0L9tUyrwlENVsDR1Uilu+rzyjchYj+8Jntf0qe1ZSM/6eLg
	r6GwSJQvjqmLo+uM=
X-Received: by 2002:a05:701a:cc01:10b0:19a:20d3:a3d6 with SMTP id a92af1059eb24-1c9b26d2bf3mr5508356c88.1.1798045301770;
        Wed, 23 Dec 2026 09:01:41 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33087166c88.2.2026.12.23.09.01.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:41 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: validate index END entries and node VCNs
Date: Thu, 24 Dec 2026 01:01:38 +0800
Message-ID: <20261223170138.74510-1-zhuruofan.zrf@alibaba-inc.com>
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

