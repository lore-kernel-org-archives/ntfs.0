Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108425;
	b=r6rMa0hnsMQZ12ljfsKd9T1qJf7zQyPnu0AfAQqiUBwn1d3mxj/aWj5UYgyv+oSgMQkA
	 dcAsHvYM8yc6+Ou+3B5VsKD+5sggpEb2Cci3x84zl97rbhpKbr/ZuCYSKPTHUzu8/xGII
	 onpFIv5Tv5Oo5lR26EerAVDdXmCfAzHqwiJJl5MJS909vzSqte1XkAUJ8NT4xtECHnrM0
	 pNFTbsrYS8dYK75jkG1eY5GJEedpctGm5b0HxgGNAbyrAKubC1Pfdx+YDJPZ99boqa/d/
	 6EjulOOwohILAQ6MAoUOxU7x2ToBCy6xL32eBSlm+38EAso+0O/pcbFPKlLhBx7FkuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
	b=XMFKE+32AiYJIZIDMY5d5tPjaDx7u3FWG5mG6Xm49+Nw1kRUn9yYEdU1J727sWIQhZol
	 +Wwhn7QAURW5dSCWo4DvIrjA21bCPcbxQSAiEaajd9bANtzaDp5NeCnDRrctax4+UdbgO
	 C4RQsG8JiNgoV214og8zyUiBn3tzGVIGNZoPkkE02eTL5qORG/xyEOj0cCEDW1ydgwHap
	 XXzfymA4QkQxuHj4EM5QuNbUErz/auIuy+QzRSH0V5n1WctTlX3IaZ3mLKDX+i7DdrhSS
	 aIos4t3wdeP1AxtByS3DBPO2gp05sFUbVRc4CgOj6cczjuDVQOoVZkL/b2BfnguUCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgWhW8as;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851D7606A320
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 10:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YgWhW8as
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38af265f23cso5391182eec.1
        for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108424; x=1798713224; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
        b=YgWhW8asZTPlOy7YYqTJ/RzjX5axe7ka84OFl9xs2TCVLHzeCHlcNZskjGL+ygGtdb
         14RXmW/O7AIePw5yjKnd6u2OiVt6MNl0VOTzxmKkuonNE6GgHKwtkVp7eqmo6Nu71xxF
         37Gy44GLHgV1QzcPDl9Mmwcr+8phHms8G5QiJlT+aj6g9Gl991IzrKZXC/XMOYx+Zfy4
         RHyHOijbvinyS2ipJSQtb3zA9j0Q/hJnSBTEPu/FtiuzK43C7ekSVtj9NXL9Ft7clrMq
         UUCdjB3k6gYtEnv01jHfQl0Sw07mKJkusihtQmxqTJUQvf5FjvcPbP0fqKqBzTkH/pmQ
         Tupw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108424; x=1798713224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Chs4qq6K2uvT3ABVQpaIKB2whdVFFdo6qtGQGRbg3ko=;
        b=Rtz2CqIzrvjpmHLDqjNHkrP6K6o7REVF+LdtfVCsdh87kgBoONBNJ1IsunNDO8rIBB
         aM2YsdKM6epsFNpsxprhoXMTRXOEPXw08paBSlnIRIZ1M46wMoX+oU1WCZSSGmhkLKQe
         KJsVdZ0nEMfI2l+gpZ3z3Sb3fCjnOYGSa6y3b9I/wqxiQSvRnEPtCUjmvRcvnwUqi267
         tUI4uX9ycE3T/m9hNv2xTtpW55JXH9sukdLOWMYTLhxx50ZhwUXPqffO7VYUoD2SedSa
         PFFmOVQJ4r/MvofIYSFsozC4szTtPxCEcr7w6a89B7hwPE2gYqxsDwCe8YgPahzH7XOx
         IWfg==
X-Forwarded-Encrypted: i=1; AL+hErEF35Fe0GYMd62hncjVN3Lg6bwhzSwUqv2jEqsEj0CS6Ze8vcGux+Gn3GXQZyJVxeERuC/U@lists.linux.dev
X-Gm-Message-State: AB4q+uHtz98rgQajE1zEc6NmfsYqz2PRnT1jHOSbfhdygWaRzHfPiqxQ
	2JhUdElYza9BPAC/B2lUgj4hTBn/w1jf/iF4LAijTnYeGqY+bQ/KquNn
X-Gm-Gg: AZFdTZdwomF7rqR1QjRkQqyHCGKPw7D+M4H+Bdya2diuoG4aaYmCDjawfxtm3cJpb3J
	vZHcTA0Vt6E270ntHzV9nR1y0rVgwz4O/bpytd6wIXN6mAOAVxlx+HNEYRTJX7RWH8tEIxkCAOx
	IJEZrmdO2lkSq8MbDsVDGIWrBzKjwOGpcUU0esZhlANIXmnM3/msh49cH9IzqdR5H33ZqCDrA/s
	iNEcHHYvT8kpT+jkGwzNhYl+NcS0Y3qWrYdlyf0pa9ha1/oNcG9JaZf38XNctGik5obv5J0ES3W
	Vh7V4L7RszH3Sau0TAEQl3DZhjJJUy1Z/EW1VkGaYsKnXhBk+Uo8uVXb5HoiYxBbhVfXXS8Z3Cp
	coZz2v8F8KlZueW2cihXuKmg7obDS9grs84Z6waJxy4VvtFKvWcuYhCz/+a/qYun/f8I+Qk5E4f
	+u6zgU/9nRlc9Yd9R7Zsks0TsgNOSDcZQs4Ro5UBmBNXAxa2mkFo8wMttquJ7cGx2ZG4wPKxPdf
	u22PZfl7L51UVoR/VdQl6j4QKyFIAfwVgdRW5PAJWSQM7p9Q7q9R/HYvp/BbHbvsLdGmub0yoOD
	RPBFgt6cLgYdz1X2XDo0ny6dx+lDxzed7KMJ/hhGyyR3l9R/cOcg/40uNe/5t0DVWGE1CQuGFAR
	7DRXjYJTurF0g3PQ=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr11897429eec.25.1798108424506;
        Thu, 24 Dec 2026 02:33:44 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm46115589eec.4.2026.12.24.02.33.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 02:33:44 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>,
	Baolin Liu <liubaolin12138@163.com>
Subject: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
Date: Thu, 24 Dec 2026 18:33:37 +0800
Message-ID: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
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

ntfs_index_entries_inconsistent() does not verify that each entry's
INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
can therefore contain a separator or INDEX_ENTRY_END entry without
INDEX_ENTRY_NODE, and a leaf block can contain entries with
INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
block carries a child VCN (such as ntfs_ib_cut_tail(),
ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
overwrite the trailing 8 bytes of such entries (which may belong to
the key or entry header) as a VCN.

In addition, ntfs_index_entry_inconsistent() checks key and view-index
data bounds against the full ie->length without accounting for the
trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
whose key or data extends into its trailing VCN can have its payload
corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
key_length or data_length exceeding the allocated entry buffer.

Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
validation and the ntfs_ie_end() break, matching fs/ntfs3's
index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
and view-index data cannot overlap the child VCN.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Suggested-by: Baolin Liu <liubaolin@kylinos.cn>

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
Changes since v2:
- Validate INDEX_ENTRY_NODE against ih->flags for every index entry
  (both separator and END entries) in ntfs_index_entries_inconsistent(),
  as suggested by Baolin Liu.
- Drop ntfs_ie_vcn_check() and its three call sites in
  ntfs_ih_reparent_end() and ntfs_index_rm_node(), as every entry is
  now validated when the index root or index block is read.
- Reserve sizeof(s64) for the trailing VCN in
  ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
  and view-index data cannot overlap the VCN or exceed the entry buffer
  after ntfs_ie_dup_novcn().

 fs/ntfs/index.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42..708ebcf 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -34,9 +34,11 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
 					 const struct index_entry *ie,
 					 __le32 collation_rule, u64 inum)
 {
+	size_t vcn_size = (ie->flags & INDEX_ENTRY_NODE) ? sizeof(s64) : 0;
+
 	if (ie->key_length &&
-	    ((le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key)) >
-	     le16_to_cpu(ie->length))) {
+	    le16_to_cpu(ie->key_length) + offsetof(struct index_entry, key) +
+	    vcn_size > le16_to_cpu(ie->length)) {
 		ntfs_error(vol->sb, "Overflow from index entry in inode %lld\n",
 				(long long)inum);
 		return -EIO;
@@ -55,9 +57,9 @@ static int ntfs_index_entry_inconsistent(const struct ntfs_volume *vol,
 			}
 		} else {
 			if (ie->data.vi.data_length &&
-			    ((le16_to_cpu(ie->data.vi.data_offset) +
-			      le16_to_cpu(ie->data.vi.data_length)) >
-			     le16_to_cpu(ie->length))) {
+			    le16_to_cpu(ie->data.vi.data_offset) +
+			    le16_to_cpu(ie->data.vi.data_length) +
+			    vcn_size > le16_to_cpu(ie->length)) {
 				ntfs_error(vol->sb,
 					"Data overflow from index entry in inode %lld\n",
 					(long long)inum);
@@ -399,6 +401,14 @@ int ntfs_index_entries_inconsistent(const struct ntfs_volume *vol,
 			return -EIO;
 		}
 
+		if (!!(ie->flags & INDEX_ENTRY_NODE) !=
+		    ((ih->flags & NODE_MASK) == INDEX_NODE)) {
+			ntfs_error(vol->sb,
+				   "Index entry node flag does not match the index header in inode %llu.",
+				   (unsigned long long)inum);
+			return -EIO;
+		}
+
 		if ((ie->flags & INDEX_ENTRY_NODE) &&
 		    ntfs_index_entry_vcn_inconsistent(vol, ie,
 						      vcn_size_bits, inum))
-- 
2.50.1 (Apple Git-155)

