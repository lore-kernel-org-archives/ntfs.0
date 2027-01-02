Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889456;
	b=xI4vH4EWbdQJhSraLmSgjRhzcIv5jxcC0HZQKfqzXOru/DbiHUwu9g8c7W+qyK0OCjeS
	 Zi0+CLuRq/223hvBrmcYr0XGvI97vLUgNWEbtNAxlv4QPsrUya37Gmh5O1ROU0oh+L+LF
	 NRtSRy/YhkXB9aHK/LsbeUxIJDZH0UDywFELJWDJi+bixEhwKzSw+NY5gLV2BwqIglJ+n
	 gTxq0rEMb7c/XbXOYVOzZsqGzMUhpM3kzK/KvhNGjNuQY4t/fyVB3hzcOTm7ID9JZU0Ag
	 nyyDhBsJ3dYrMiOQLPob52Nk4+n8bptuDovCQ3c7Nja19WI3y67wbKE6VzdJT7h9lsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889456;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yeP7QBoBWVlrnN6mKTAyWv9NO++GQdOstBsihv8rb8g=;
	b=JW2LiakynKQgCRcUwMr5VuULzMrrJvA94qagD3ZFQt+F3sTuflc8CeTE940l/gdC8NJk
	 +PYk5s+VArmGkDBu1I1bPotJ72ZUyqurRQMURYEVAGz+kscxTrvCiNWHkJM2VbbWyZZoj
	 XVpEP+Btza3oVo57BoxQhkjaijrJi8xeKVZSY6odAR68+2Wsop/QfBSBLwwI6gkoyDsBZ
	 tEF//bJiyPJs0jErgJ6gdlcq0l+9ZV77zgVt/Dn5qH1bWFrTJkS/izYcb3GB/tZi17/xM
	 22PUg4nfVgDp8ycwJ/Zpscaf0bYs+bNFqFlqcXmxpEi4/oQcCPcWrBejQpp/5ZKfr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EzB3SPjy;
	arc=none smtp.remote-ip=95.215.58.102
Received: from out-102.mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0E6606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EzB3SPjy
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=A+4nQBpJAPITxcK+Eymo5sUly0M0ocnQJOLf4ALn5a4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798889454; v=1; x=1799494254;
 b=EzB3SPjyoMh35eVWt6WwBzy4OZRDCVk+SXqcC7BmmnwsocGtN7S8pYb2uKd1O3hJlhSWnCta
 VcHl8XHotVyikcEwoKWRC5oMVAUkH821TeMChXzRztmq+4sOSM3+H3UaKTmxVgNHisclQbJh7Vf
 wdvESa5o0Yo2wwVhIX2NjoMc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ae8f627a5ad06c40;
	Sat, 02 Jan 2027 11:30:53 +0000
X-Mizu-Trace-ID: ae8f627a5ad06c40
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 1/2] writeback: add a mapping flag to opt out of cgroup writeback
Date: Sat,  2 Jan 2027 19:30:41 +0800
Message-ID: <e31861de487e9b89280e881e81a2079e9a3933ab.1798888824.git.liubaolin@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798888824.git.liubaolin@kylinos.cn>
References: <20261224151809.665945-1-baolin.liu@linux.dev> <cover.1798888824.git.liubaolin@kylinos.cn>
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

SB_I_CGROUPWB opts every inode of a filesystem into cgroup writeback.
ntfs keeps its metadata in inodes of its own superblock, unlike other
filesystems that keep it in the block device page cache, and has no way
to keep them out.

Add AS_NO_CGROUP_WRITEBACK and make inode_cgwb_enabled() return false
for a mapping that carries it.  AS_KERNEL_FILE cannot be used: it only
affects memcg accounting, and btrfs sets it on its btree inode, whose
writeback is accounted to cgroups.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 include/linux/backing-dev.h |  7 ++++++-
 include/linux/pagemap.h     | 11 +++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/include/linux/backing-dev.h b/include/linux/backing-dev.h
index a021b12fffd1..6dd37ea0946f 100644
--- a/include/linux/backing-dev.h
+++ b/include/linux/backing-dev.h
@@ -11,6 +11,7 @@
 
 #include <linux/kernel.h>
 #include <linux/fs.h>
+#include <linux/pagemap.h>
 #include <linux/sched.h>
 #include <linux/device.h>
 #include <linux/writeback.h>
@@ -165,7 +166,8 @@ void wb_blkcg_offline(struct cgroup_subsys_state *css);
  *
  * Cgroup writeback requires support from the filesystem.  Also, both memcg and
  * iocg have to be on the default hierarchy.  Test whether all conditions are
- * met.
+ * met.  A mapping marked with mapping_set_no_cgroup_writeback() never takes
+ * part in it.
  *
  * Note that the test result may change dynamically on the same inode
  * depending on how memcg and iocg are configured.
@@ -174,6 +176,9 @@ static inline bool inode_cgwb_enabled(struct inode *inode)
 {
 	struct backing_dev_info *bdi = inode_to_bdi(inode);
 
+	if (mapping_no_cgroup_writeback(inode->i_mapping))
+		return false;
+
 	return cgroup_subsys_on_dfl(memory_cgrp_subsys) &&
 		cgroup_subsys_on_dfl(io_cgrp_subsys) &&
 		(bdi->capabilities & BDI_CAP_WRITEBACK) &&
diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc..3b126b136059 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -203,6 +203,7 @@ enum mapping_flags {
 	AS_WRITEBACK_MAY_DEADLOCK_ON_RECLAIM = 9,
 	AS_KERNEL_FILE = 10,	/* mapping for a fake kernel file that shouldn't
 				   account usage to user cgroups */
+	AS_NO_CGROUP_WRITEBACK = 11,	/* keep writeback out of cgroup writeback */
 	/* Bits 16-25 are used for FOLIO_ORDER */
 	AS_FOLIO_ORDER_BITS = 5,
 	AS_FOLIO_ORDER_MIN = 16,
@@ -333,6 +334,16 @@ static inline bool mapping_writeback_may_deadlock_on_reclaim(const struct addres
 	return test_bit(AS_WRITEBACK_MAY_DEADLOCK_ON_RECLAIM, &mapping->flags);
 }
 
+static inline void mapping_set_no_cgroup_writeback(struct address_space *mapping)
+{
+	set_bit(AS_NO_CGROUP_WRITEBACK, &mapping->flags);
+}
+
+static inline bool mapping_no_cgroup_writeback(const struct address_space *mapping)
+{
+	return test_bit(AS_NO_CGROUP_WRITEBACK, &mapping->flags);
+}
+
 static inline gfp_t mapping_gfp_mask(const struct address_space *mapping)
 {
 	return mapping->gfp_mask;
-- 
2.53.0

