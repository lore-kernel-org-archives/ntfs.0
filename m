Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847656;
	b=Cn2eVai/5hydmUyL6TW3ZQWoccl5GJSBzbk46IRbCxQEXfUPBFYsLziDSSpDV5B60gii
	 o+AKJ5jCsA5AQhCUIDD6mImMjqF+k+XPtLode6wployGm0r0PB+RhRq0mfqAwCbGeTz9W
	 Griyj5BktP9nGnq92UT2325+HbKgKjTfXbOMUmdFQNPHht5dtDwnhFkCf3n4rOGfXjjXR
	 nzNX67a2V08bMkwKVG+HCFPAisP/GdcLWe0XLKem7PBlDM4P2ggm8OSrA3vFLDL8DjIG3
	 ihc0292QqNi9xPexnRVG1gWLHDOHYjF8K5/n4YVXXINhx3wFKmq3k4kPWEB/zwrwnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847656;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pU17bzg0xXHKfckxI/8UWvV2q8dvUQGnKjrQluc+Exk=;
	b=PbQ94+AYUo3v9bWKFmrGJcQ9eIE5OtFZlVYwQeF7YdWvfpWwTSyV0YJfo8b7kZqLlL/i
	 bo4+ftTZwJzSXOVyY1ketva0U9iMxljfcbg263sCCXXjn22QPRRGDozthFa3vZDk29vi4
	 NkmUPIT6XG5TzpqsqeICslsZ1uTXisWVSzY+McDWmgmA7mQjkebUr0IoOwV4szJCyJQjn
	 n1IqJJ5b82PLcO5xEY9bJgUXbR3e0hx7G1UTwSYyKrSSQUN1AwYYYhpg647WNFc7Tc4jq
	 zQdiPF12NU6uf9LckmOvaFJ6WaU20BI8Xljxj6Ty8Gnso6kUbRrYGJGtlWLtUNfS8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qwxuGpER;
	arc=none smtp.remote-ip=91.218.175.136
Received: from mta0.migadu.com (out-136.mta0.migadu.com [91.218.175.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D55606A335
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D55606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qwxuGpER
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=2PTwbNPICWafcAxLCgsE08ptLCwVc02Y9ovd0Uapm7Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847654; v=1; x=1798452454;
 b=qwxuGpERK2WS6XLnHfxypd9MbfEamywHIV+M0hQekDiq6tRet5VLN20Kk+x+HxKCRDRs1zAT
 U74a3y6UbNaRucjVQ4L7skJGrjkhP3eGGAobBOV/rOqyJbOGTA1zMNEELY+7cqx4DIoouNjy3NL
 gqvclYxw7fT9zQCJodW0q5T8=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 6d87a7080764ed8f;
	Mon, 21 Dec 2026 10:07:34 +0000
X-Mizu-Trace-ID: 6d87a7080764ed8f
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 05/10] ntfs: keep space for MFT growth during delayed allocation
Date: Mon, 21 Dec 2026 18:06:49 +0800
Message-ID: <20261221100654.1774911-6-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221100654.1774911-1-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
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

Delayed allocation reserves data clusters but leaves no space for the
MFT and attribute lists needed to describe them. Near ENOSPC, writeback
can fail after buffered writes have succeeded.

Keep 2% of the volume, capped at 4096 clusters, out of new data allocations
and delayed-allocation reservations. Allow MFT growth for extent records
and attribute-list allocations to use it while respecting outstanding
data reservations. MFT growth for new files must leave the reserve intact,
including when allocating O_TMPFILE inodes. Preserve allocation placement.

Exclude the reserve from f_bavail, including for root. Document the space
cost and that this fixed reserve cannot guarantee every metadata update.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")

Link: https://sashiko.dev/#/patchset/20261203040352.1161120-1-liubaolin12138%40163.com
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 18 +++++++++++++++++
 fs/ntfs/attrib.c                   | 10 +++++-----
 fs/ntfs/attrlist.c                 |  2 +-
 fs/ntfs/file.c                     |  3 ++-
 fs/ntfs/lcnalloc.c                 | 26 +++++++++++++++---------
 fs/ntfs/lcnalloc.h                 | 16 ++++++++++++++-
 fs/ntfs/mft.c                      | 32 ++++++++++++++++++++----------
 fs/ntfs/super.c                    | 18 ++++++++++++++---
 fs/ntfs/volume.h                   |  2 ++
 9 files changed, 97 insertions(+), 30 deletions(-)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index 6353011178..bdb32efa73 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -11,6 +11,7 @@ The Linux NTFS filesystem driver
    - Utilities support
    - Linux file attributes
    - Temporary files
+   - Space accounting
    - Supported mount options
 
 
@@ -78,6 +79,23 @@ Named stream ioctls cannot create or open streams on an unpublished
 temporary file. They can be used after the file has been linked.
 
 
+Space accounting
+================
+
+The driver keeps up to 2% of the volume, capped at 4096 clusters, available
+for growth of the MFT and attribute lists. These structures may need more
+space when delayed writes are converted into allocated extents. New file
+data allocations cannot use this reserve, including writes by root.
+MFT growth for a new file also leaves the reserve intact; growth needed
+for an extent record can use it. The fixed reserve does not guarantee
+space for every possible metadata update.
+
+``statfs(2)`` excludes delayed allocation reservations from ``f_bfree``
+and also excludes the metadata reserve from ``f_bavail``. The reserve is
+an allocation policy, not an on-disk allocation; it is independent of the
+placement preference controlled by ``mft_zone_multiplier``.
+
+
 Supported mount options
 =======================
 
diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6145d62531..a0232da10f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2132,7 +2132,7 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 		/* Start by allocating clusters to hold the attribute value. */
 		rl = ntfs_cluster_alloc(vol, 0,
 				ntfs_bytes_to_cluster(vol, new_size),
-				-1, DATA_ZONE, true, false, false);
+				-1, ntfs_attr_alloc_zone(ni), true, false, false);
 		if (IS_ERR(rl)) {
 			err = PTR_ERR(rl);
 			ntfs_debug("Failed to allocate cluster%s, error code %i.",
@@ -4850,7 +4850,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 					ntfs_bytes_to_cluster(vol, ni->allocated_size),
 					first_free_vcn -
 					ntfs_bytes_to_cluster(vol, ni->allocated_size),
-					lcn_seek_from, DATA_ZONE, false,
+					lcn_seek_from, ntfs_attr_alloc_zone(ni), false,
 					ni->type == AT_ATTRIBUTE_LIST, false);
 			if (IS_ERR(rl)) {
 				ntfs_debug("Cluster allocation failed (%lld)",
@@ -4879,7 +4879,7 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 						first_free_vcn -
 						ntfs_bytes_to_cluster(vol,
 								ni->allocated_size),
-						lcn_seek_from, DATA_ZONE, false,
+						lcn_seek_from, ntfs_attr_alloc_zone(ni), false,
 						false, false);
 				if (IS_ERR(rl)) {
 					err = PTR_ERR(rl);
@@ -5587,8 +5587,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	}
 
-	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from,
+				 ntfs_attr_alloc_zone(ni), false, true, true);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;
diff --git a/fs/ntfs/attrlist.c b/fs/ntfs/attrlist.c
index 7e7440c5f2..8a52343f0a 100644
--- a/fs/ntfs/attrlist.c
+++ b/fs/ntfs/attrlist.c
@@ -114,7 +114,7 @@ static int ntfs_attrlist_repack(struct inode *attr_vi,
 	}
 
 	/* A single run keeps the mapping pairs at the minimum size. */
-	new_rl = ntfs_cluster_alloc(vol, 0, nr_clusters, -1, DATA_ZONE,
+	new_rl = ntfs_cluster_alloc(vol, 0, nr_clusters, -1, METADATA_ZONE,
 				    true, true, false);
 	if (IS_ERR(new_rl)) {
 		err = PTR_ERR(new_rl);
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108ce..b666c283f6 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1483,7 +1483,8 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
 		need_space = end_vcn - start_vcn;
 	if (need_space > 0 &&
 	    need_space > (atomic64_read(&vol->free_clusters) -
-			  atomic64_read(&vol->dirty_clusters))) {
+			  atomic64_read(&vol->dirty_clusters) -
+			  vol->mft_reserved_clusters)) {
 		err = -ENOSPC;
 		goto out;
 	}
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index fb2dc76577..1e58c13186 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -122,16 +122,18 @@ static s64 max_empty_bit_range(unsigned char *buf, int size)
  * @start_vcn:		vcn of the first allocated cluster
  * @count:		number of clusters to allocate
  * @start_lcn:		starting lcn at which to allocate the clusters or -1 if none
- * @zone:		zone from which to allocate (MFT_ZONE or DATA_ZONE)
+ * @zone:		allocation policy, optionally with NTFS_ALLOC_NORESERVE
  * @is_extension:	if true, the caller is extending an attribute
  * @is_contig:		if true, require contiguous allocation
- * @is_dealloc:		if true, the allocation is for deallocation purposes
+ * @is_dealloc:		if true, consume an existing delayed allocation reservation
  *
  * Allocate @count clusters preferably starting at cluster @start_lcn or at the
  * current allocator position if @start_lcn is -1, on the mounted ntfs volume
  * @vol. @zone is either DATA_ZONE for allocation of normal clusters or
  * MFT_ZONE for allocation of clusters for the master file table, i.e. the
- * $MFT/$DATA attribute.
+ * $MFT/$DATA attribute. METADATA_ZONE uses DATA_ZONE placement but may use
+ * the metadata reserve, as may MFT_ZONE, unless NTFS_ALLOC_NORESERVE is set.
+ * Neither may consume outstanding delayed allocation reservations.
  *
  * @start_vcn specifies the vcn of the first allocated cluster.  This makes
  * merging the resulting runlist with the old runlist easier.
@@ -182,7 +184,7 @@ static s64 max_empty_bit_range(unsigned char *buf, int size)
  */
 struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 start_vcn,
 		const s64 count, const s64 start_lcn,
-		const int zone,
+		int zone,
 		const bool is_extension,
 		const bool is_contig,
 		const bool is_dealloc)
@@ -201,10 +203,13 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 	unsigned int memalloc_flags;
 	u8 has_guess, used_zone_pos;
 	pgoff_t index;
+	bool noreserve = zone & NTFS_ALLOC_NORESERVE;
 
-	ntfs_debug("Entering for start_vcn 0x%llx, count 0x%llx, start_lcn 0x%llx, zone %s_ZONE.",
-			start_vcn, count, start_lcn,
-			zone == MFT_ZONE ? "MFT" : "DATA");
+	zone &= ~NTFS_ALLOC_NORESERVE;
+	ntfs_debug("Entering for start_vcn 0x%llx, count 0x%llx, start_lcn 0x%llx, zone %s_ZONE, noreserve %d.",
+		   start_vcn, count, start_lcn,
+		   zone == MFT_ZONE ? "MFT" :
+		   zone == METADATA_ZONE ? "METADATA" : "DATA", noreserve);
 
 	lcnbmp_vi = vol->lcnbmp_ino;
 	if (start_vcn < 0 || start_lcn < LCN_HOLE ||
@@ -223,8 +228,11 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 
 	/* Take the lcnbmp lock for writing. */
 	down_write(&vol->lcnbmp_lock);
-	if (is_dealloc == false)
+	if (!is_dealloc) {
 		free_clusters -= atomic64_read(&vol->dirty_clusters);
+		if (zone == DATA_ZONE || noreserve)
+			free_clusters -= vol->mft_reserved_clusters;
+	}
 
 	if (free_clusters < count) {
 		err = -ENOSPC;
@@ -253,7 +261,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 	zone_start = start_lcn;
 
 	if (zone_start < 0) {
-		if (zone == DATA_ZONE)
+		if (zone != MFT_ZONE)
 			zone_start = vol->data1_zone_pos;
 		else
 			zone_start = vol->mft_zone_pos;
diff --git a/fs/ntfs/lcnalloc.h b/fs/ntfs/lcnalloc.h
index d9ac622e46..cc43ffad41 100644
--- a/fs/ntfs/lcnalloc.h
+++ b/fs/ntfs/lcnalloc.h
@@ -18,15 +18,29 @@
  * FIRST_ZONE		For sanity checking.
  * MFT_ZONE		Allocate from $MFT zone.
  * DATA_ZONE		Allocate from $DATA zone.
+ * METADATA_ZONE		Use $DATA placement, allowing the metadata reserve.
  * LAST_ZONE		For sanity checking.
  */
 enum {
 	FIRST_ZONE	= 0,
 	MFT_ZONE	= 0,
 	DATA_ZONE	= 1,
-	LAST_ZONE	= 1,
+	METADATA_ZONE	= 2,
+	LAST_ZONE	= 2,
 };
 
+/* Keep the placement policy, but do not consume the metadata reserve. */
+#define NTFS_ALLOC_NORESERVE	BIT(2)
+
+static inline int ntfs_attr_alloc_zone(const struct ntfs_inode *ni)
+{
+	if (ni->mft_no == FILE_MFT)
+		return ni->type == AT_DATA ? MFT_ZONE : METADATA_ZONE;
+	if (ni->type == AT_ATTRIBUTE_LIST)
+		return METADATA_ZONE;
+	return DATA_ZONE;
+}
+
 struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol,
 		const s64 start_vcn, const s64 count, const s64 start_lcn,
 		const int zone,
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index c998fc1d1e..09ba4aeb4f 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1319,6 +1319,7 @@ static int ntfs_mft_attr_extend(struct ntfs_inode *ni,
 /*
  * ntfs_mft_bitmap_extend_allocation_nolock - extend mft bitmap by a cluster
  * @vol:	volume on which to extend the mft bitmap attribute
+ * @use_reserve:	allow metadata reserve use for an extent record
  *
  * Extend the mft bitmap attribute on the ntfs volume @vol by one cluster.
  *
@@ -1333,7 +1334,8 @@ static int ntfs_mft_attr_extend(struct ntfs_inode *ni,
  *	    - This function takes vol->lcnbmp_lock for writing and releases it
  *	      before returning.
  */
-static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
+static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol,
+						    bool use_reserve)
 {
 	s64 lcn;
 	s64 ll;
@@ -1414,7 +1416,9 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 	 */
 	if (*b != 0xff && !(*b & tb) &&
 	    vol->lcn_empty_bits_per_page[ll >> PAGE_SHIFT] &&
-	    ntfs_available_clusters_count(vol, 1) > 0) {
+	    atomic64_read(&vol->free_clusters) >
+			atomic64_read(&vol->dirty_clusters) +
+			(use_reserve ? 0 : vol->mft_reserved_clusters)) {
 		/* Next cluster is free, allocate it. */
 		*b |= tb;
 		folio_mark_dirty(folio);
@@ -1436,8 +1440,10 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 		up_write(&vol->lcnbmp_lock);
 alloc_cluster:
 		/* Allocate a cluster from the DATA_ZONE. */
-		rl2 = ntfs_cluster_alloc(vol, rl[1].vcn, 1, lcn, DATA_ZONE,
-				true, false, false);
+		rl2 = ntfs_cluster_alloc(vol, rl[1].vcn, 1, lcn,
+					 METADATA_ZONE | (use_reserve ? 0 :
+					 NTFS_ALLOC_NORESERVE),
+					 true, false, false);
 		if (IS_ERR(rl2)) {
 			up_write(&mftbmp_ni->runlist.lock);
 			ntfs_error(vol->sb,
@@ -1774,6 +1780,7 @@ static int ntfs_mft_bitmap_extend_initialized_nolock(struct ntfs_volume *vol)
 /*
  * ntfs_mft_data_extend_allocation_nolock - extend mft data attribute
  * @vol:	volume on which to extend the mft data attribute
+ * @use_reserve:	allow metadata reserve use for an extent record
  *
  * Extend the mft data attribute on the ntfs volume @vol by 16 mft records
  * worth of clusters or if not enough space for this by two mft records worth
@@ -1791,7 +1798,8 @@ static int ntfs_mft_bitmap_extend_initialized_nolock(struct ntfs_volume *vol)
  *	    - This function calls functions which take vol->lcnbmp_lock for
  *	      writing and release it before returning.
  */
-static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol)
+static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol,
+						  bool use_reserve)
 {
 	s64 lcn;
 	s64 old_last_vcn;
@@ -1867,7 +1875,8 @@ static int ntfs_mft_data_extend_allocation_nolock(struct ntfs_volume *vol)
 
 	do {
 		alloc_rl = ntfs_cluster_alloc(vol, old_last_vcn, nr, lcn,
-				MFT_ZONE, true, false, false);
+				MFT_ZONE | (use_reserve ? 0 : NTFS_ALLOC_NORESERVE),
+				true, false, false);
 		if (!IS_ERR(alloc_rl))
 			break;
 		if (PTR_ERR(alloc_rl) != -ENOSPC || nr == min_nr) {
@@ -2506,9 +2515,10 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	if (old_data_initialized + 8 > old_data_size) {
 		/* Need to extend bitmap by one more cluster. */
 		ntfs_debug("mftbmp: initialized_size + 8 > allocated_size.");
-		err = ntfs_mft_bitmap_extend_allocation_nolock(vol);
+		err = ntfs_mft_bitmap_extend_allocation_nolock(vol, base_ni);
 		if (err == -EAGAIN)
-			err = ntfs_mft_bitmap_extend_allocation_nolock(vol);
+			err = ntfs_mft_bitmap_extend_allocation_nolock(vol,
+								       base_ni);
 
 		if (unlikely(err)) {
 			if (!base_ni || base_ni->mft_no != FILE_MFT)
@@ -2591,9 +2601,11 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 				mft_ni->initialized_size);
 		while (ll > mft_ni->allocated_size) {
 			read_unlock_irqrestore(&mft_ni->size_lock, flags);
-			err = ntfs_mft_data_extend_allocation_nolock(vol);
+			err = ntfs_mft_data_extend_allocation_nolock(vol,
+								     base_ni);
 			if (err == -EAGAIN)
-				err = ntfs_mft_data_extend_allocation_nolock(vol);
+				err = ntfs_mft_data_extend_allocation_nolock(vol,
+									     base_ni);
 
 			if (unlikely(err)) {
 				ntfs_error(vol->sb, "Failed to extend mft data allocation.");
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 71c62314c2..f2d11b04a9 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -14,6 +14,7 @@
 #include <linux/sched/mm.h>
 #include <linux/fs_context.h>
 #include <linux/fs_parser.h>
+#include <linux/math64.h>
 
 #include "sysctl.h"
 #include "logfile.h"
@@ -1034,6 +1035,16 @@ static void ntfs_setup_allocators(struct ntfs_volume *vol)
 {
 	s64 mft_zone_size, mft_lcn;
 
+	/*
+	 * Keep a bounded pool for the metadata needed to describe new runs.
+	 * Delayed allocation reserves data before its mapping pairs are built;
+	 * allowing data to consume all free clusters can strand those writes.
+	 * Like ext4's metadata reserve, use 2% of the volume, capped at 4096
+	 * clusters. This is separate from the MFT zone's placement preference.
+	 */
+	vol->mft_reserved_clusters = min_t(s64, div_s64(vol->nr_clusters, 50),
+					   4096);
+
 	ntfs_debug("vol->mft_zone_multiplier = 0x%x",
 			vol->mft_zone_multiplier);
 	/* Determine the size of the MFT zone. */
@@ -2424,7 +2435,7 @@ s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_clusters)
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
 	free_clusters = atomic64_read(&vol->free_clusters) -
-		atomic64_read(&vol->dirty_clusters);
+		atomic64_read(&vol->dirty_clusters) - vol->mft_reserved_clusters;
 	if (free_clusters <= 0)
 		return -ENOSPC;
 	else if (free_clusters < nr_clusters)
@@ -2558,8 +2569,9 @@ static int ntfs_statfs(struct dentry *dentry, struct kstatfs *sfs)
 	if (size < 0LL)
 		size = 0LL;
 
-	/* Free blocks avail to non-superuser, same as above on NTFS. */
-	sfs->f_bavail = sfs->f_bfree = size;
+	sfs->f_bfree = size;
+	/* The metadata reserve is unavailable to file data, even for root. */
+	sfs->f_bavail = max_t(s64, size - vol->mft_reserved_clusters, 0);
 
 	/* Number of inodes in filesystem (at this point in time). */
 	read_lock_irqsave(&mft_ni->size_lock, flags);
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9c..284c3d81aa 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -89,6 +89,7 @@
  * @bad_clusters: Number of clusters recorded in $BadClus:$Bad.
  * @free_mft_records: Track the free mft records.
  * @dirty_clusters: Number of clusters that are dirty.
+ * @mft_reserved_clusters: Space kept for MFT and attribute list growth.
  * @sparse_compression_unit: Size of compression/sparse unit in clusters.
  * @lcn_empty_bits_per_page: Number of empty bits per page in the LCN bitmap.
  * @precalc_work: Work structure for background pre-calculation tasks.
@@ -163,6 +164,7 @@ struct ntfs_volume {
 	atomic64_t free_clusters;
 	atomic64_t free_mft_records;
 	atomic64_t dirty_clusters;
+	s64 mft_reserved_clusters;
 	u8 sparse_compression_unit;
 	unsigned int *lcn_empty_bits_per_page;
 	struct work_struct precalc_work;
-- 
2.53.0

